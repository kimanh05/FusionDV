#!/usr/bin/env python3
"""Independent directed closure using the pinned C70 harness and exact native keys."""
import collections
import csv
import json
from pathlib import Path
import shutil
import struct
import subprocess
import sys
import zipfile

import c70_checkpoint_20261105 as checkpoint
import mentor_fp_check_20261104 as fp

F, OLD = checkpoint.F, checkpoint.OLD
FP = F / 'reports/mentor_fp_check_20261104'


def programs():
    for precision, fmt in [('s', '>f'), ('d', '>d')]:
        for kind, signed, bits in [('w', True, 32), ('wu', False, 32),
                                   ('l', True, 64), ('lu', False, 64)]:
            low = -(1 << (bits - 1)) if signed else 0
            high = (1 << (bits - int(signed))) - 1
            significant_bits = 24 if precision == 's' else 53
            dropped_bits = max(0, high.bit_length() - significant_bits)
            representable_high = (high >> dropped_bits) << dropped_bits
            for label, value in [('min', low), ('near_max', representable_high), ('oor', high + 1)]:
                operand = int.from_bytes(struct.pack(fmt, float(value)), 'big')
                if precision == 's':
                    operand |= 0xffffffff00000000
                yield f'fcvt_{kind}_{precision}_{label}', [
                    f'li t0,{operand:#x}', 'fmv.d.x f0,t0',
                    f'fcvt.{kind}.{precision} t3,f0,rtz', 'csrr t6,fflags',
                ], f'cg_{"f" if precision == "s" else "d"}_ext_conv.cross_conv_opcode_boundary.FCVT_{kind.upper()}_{precision.upper()}'
    for group, lines in [
        ('wide_registers', ['li sp,7', 'li t1,3', 'li s0,2', 'c.mv sp,t1', 'c.mv t1,s0',
                            'c.add sp,s0', 'c.add t1,s0', 'c.slli sp,3', 'c.slli t1,3']),
        ('immediate_edges', ['li sp,0x80008000', 'c.addi16sp sp,-512', 'c.addi16sp sp,496',
                             'c.addi4spn s1,sp,4', 'c.addi4spn a0,sp,1020',
                             'c.lui t1,31', 'c.lui s0,1', 'c.andi a0,-32', 'c.andi a0,31']),
    ]:
        yield 'compressed_' + group, ['.option rvc', *lines, '.option norvc'], 'cg_compressed.'


def make_test(out, name, body, target):
    test = out / 'tests' / name
    test.mkdir(parents=True)
    source, elf = test / 'test.S', test / 'test.elf'
    lines = [
        '.section .text.init,"ax",@progbits', '.option norvc', '.option norelax',
        '.globl _start', '_start:', 'la t0,fail', 'csrw mtvec,t0',
        'li t0,0x6000', 'csrs mstatus,t0', 'csrw fcsr,zero', *body,
        'li a0,1', 'j finish', 'fail: li a0,3', 'finish:', 'la t0,tohost',
        'sd a0,0(t0)', 'fence rw,rw', 'halt: j halt', '.section .tohost,"aw",@progbits',
        '.balign 64', '.globl tohost', 'tohost: .dword 0', '.balign 64',
        '.globl fromhost', 'fromhost: .dword 0',
    ]
    source.write_text('\n'.join(lines) + '\n')
    command = ['riscv64-unknown-elf-gcc', '-march=rv64imafdc_zicsr_zifencei', '-mabi=lp64d',
               '-mcmodel=medany', '-nostdlib', '-nostartfiles', '-Wl,--no-relax',
               '-Wl,--build-id=none', '-T', str(out / 'test.ld'), str(source), '-o', str(elf)]
    fp.m.save(test / 'compile_command.json', command)
    with (test / 'compile.log').open('w') as log:
        result = subprocess.run(command, stdout=log, stderr=subprocess.STDOUT)
    if result.returncode:
        return dict(name=name, target=target, compile_returncode=result.returncode)
    return dict(name=name, target=target, compile_returncode=0, origin='POST_E0_DIRECTED',
                elf=str(elf), elf_sha256=fp.m.sha(elf),
                spike_command=[str(fp.m.SPIKE), '-l', '--log-commits', '--isa=rv64gc', str(elf)],
                simulator=str(OLD / 'harness/Variane_native_signature'), cases=[])


def bin_id(key):
    return key.split(b'\x01h\x02')[1].decode()


def main():
    if len(sys.argv) != 2:
        raise SystemExit('Usage: directed_closure_20261105.py NEW_OUTPUT_DIR')
    out = Path(sys.argv[1]).resolve()
    out.mkdir()
    fp.m.O = out
    shutil.copy2(FP / 'test.ld', out / 'test.ld')
    pins = checkpoint.read_json(FP / 'protected_sha256.json')
    assert all(fp.m.sha(p) == h for p, h in pins.items())
    with zipfile.ZipFile(checkpoint.OUT) as z:
        manifest = json.loads(z.read('SHA256.json'))
        assert all(checkpoint.sha(z.read(name)) == h for name, h in manifest.items())
        obs = checkpoint.native(z.read('scope/cumulative_scoped_observed.dat'))
        valid_c70 = checkpoint.native(z.read('scope/cumulative_scoped_validated.dat'))
        holes = list(csv.DictReader(z.read('scope/missing_bins.tsv').decode().splitlines(), delimiter='\t'))
    val = checkpoint.native((FP / 'validated_merged.dat').read_bytes())
    assert obs.keys() == val.keys() == valid_c70.keys()
    assert sum(v > 0 for v in val.values()) == 1257
    ignored = {key for key in obs if b'\x01bin_type\x02ignore' in key}
    if len(ignored) != 6:
        with (OLD / 'exact_bin_policy.tsv').open() as policy:
            ids = {row['id'] for row in csv.DictReader(policy, delimiter='\t')
                   if row['disposition'] == 'NATIVE_IGNORE'}
        ignored = {key for key in obs if bin_id(key) in ids}
    assert len(ignored) == 6
    original_obs, original_val = obs.copy(), val.copy()

    def merge(base, row):
        hits = checkpoint.native(Path(row['coverage_output']).read_bytes())
        assert hits.keys() == base.keys()
        new = sorted(bin_id(key) for key in base if not base[key] and hits[key])
        for key in base:
            base[key] += hits[key]
        return new

    for filename in ['results.json', 'isolated_results.json']:
        for row in checkpoint.read_json(FP / filename):
            if row.get('coverage_eligible'):
                merge(obs, row)
    fp_observed = obs.copy()

    inventory = [make_test(out, *program) for program in programs()]
    for t in inventory:
        t['requested_bins'] = [row['bin'] for row in holes if row['bin'].startswith(t['target'])]
    fp.m.save(out / 'inventory.json', inventory)
    results = []
    for index, test in enumerate(inventory):
        if test['compile_returncode']:
            results.append(test)
            continue
        row = fp.run((index, test))
        row['new_observed'] = merge(obs, row) if row['coverage_eligible'] else []
        row['new_validated'] = merge(val, row) if row['strict_pass'] else []
        results.append(row)
        fp.m.save(out / 'results.json', results)
    fp.m.save(out / 'results.json', results)

    def score(base):
        return dict(raw_hit=sum(v > 0 for v in base.values()), raw_total=len(base),
                    applicable_hit=sum(v > 0 for k, v in base.items() if k not in ignored),
                    applicable_total=len(base) - len(ignored))

    for label, bins in [('observed', obs), ('validated', val)]:
        with (out / f'{label}.dat').open('wb') as f:
            f.write(b'# SystemC::Coverage-3\n')
            for key, hits in bins.items():
                f.write(b"C '" + key + b"' " + str(hits).encode() + b'\n')
    with (out / 'remaining_bins.tsv').open('w') as f:
        writer = csv.writer(f, delimiter='\t')
        writer.writerow(['group', 'bin', 'observed_hit', 'validated_hit'])
        for key in sorted(obs, key=bin_id):
            if key not in ignored and not val[key]:
                bid = bin_id(key)
                writer.writerow([bid.split('.')[0], bid, int(bool(obs[key])), 0])
    assert all(fp.m.sha(p) == h for p, h in pins.items())
    summary = dict(c70_observed=score(original_obs), c70_validated=score(valid_c70),
                   post_fp_observed=score(fp_observed), post_fp_validated=score(original_val),
                   final_observed=score(obs), final_validated=score(val),
                   tests=len(results), dut_completion=sum(bool(r.get('dut_completion')) for r in results),
                   strict_pass=sum(bool(r.get('strict_pass')) for r in results),
                   compile_errors=sum(bool(r['compile_returncode']) for r in results),
                   c70_sha256=fp.m.sha(checkpoint.OUT),
                   new_observed=sorted(bin_id(k) for k in obs if obs[k] and not fp_observed[k]),
                   new_validated=sorted(bin_id(k) for k in val if val[k] and not original_val[k]),
                   observed_remaining_by_group=collections.Counter(bin_id(k).split('.')[0] for k in obs if k not in ignored and not obs[k]),
                   protected_hashes_match=True)
    fp.m.save(out / 'summary.json', summary)
    print(json.dumps(summary, indent=2))


if __name__ == '__main__':
    main()
