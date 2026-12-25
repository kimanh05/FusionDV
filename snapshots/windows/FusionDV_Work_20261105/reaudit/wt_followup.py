"""Single-worker WT follow-up. Never writes to the seed or protected paths."""
import json
import shutil
import sys
from pathlib import Path

from audit import BASE, C, OUT, rows, sha, write
from oracle import R, csr_reads

SIM = C / 'work-ver-cov/Variane_testharness'
SEED = BASE.parent / 'reaudit_directed_final_20261105T085152Z'
HARNESS = BASE.parent / 'scope_continue_20261104/harness/Variane_native_signature'
SCRATCH = 'cg_trap_context.'


def programs():
    for csr, addr in [('mscratch', 0x340), ('sscratch', 0x140)]:
        patterns = [('pattern_0x0', 0), ('pattern_0xFFFFFFFFFFFFFFFF', -1)]
        patterns += [(f'walking_1_each_writable_bit[{i}]', 1 << i) for i in range(64)]
        targets = {SCRATCH + 'cp_scratch_csr.' + csr: f'{csr} write and read back all 66 patterns'}
        body = []
        for pattern, value in patterns:
            for suffix in ('cp_scratch_pattern.' + pattern, f'cross_scratch_csr_pattern.{csr}_x_{pattern}'):
                targets[SCRATCH + suffix] = f'{csr} write/read exact value {value & ((1 << 64)-1):#018x}'
            body += [f'li t0,{value:#x}', f'csrw {csr},t0', f'csrr t1,{csr}', 'bne t0,t1,fail']
        mutant = body.copy()
        mutant[-1] = 'beq t0,t1,fail'
        yield csr, body, mutant, targets, addr, [v & ((1 << 64)-1) for _, v in patterns]

    body = ['la s0,test_data', 'li t0,41', 'sd t0,0(s0)', 'li t1,1',
            'amoadd.d.aqrl t2,t1,(s0)', 'ld t3,0(s0)', 'li t4,42',
            'bne t2,t0,fail', 'bne t3,t4,fail', 'j done', '.balign 8',
            'test_data: .dword 0', 'done:']
    mutant = [line.replace('li t4,42', 'li t4,43') for line in body]
    yield 'ram_amoadd', body, mutant, {'cg_memory_map.cp_access_type.AMO':
        'RAM AMOADD.D returns 41 and changes the addressed doubleword to 42'}, None, []

    body = ['li s0,0x20000000', 'li s1,0x20000400', 'csrw pmpaddr0,s0',
            'csrw pmpaddr1,s1', 'li s2,0x8900', 'csrw pmpcfg0,s2',
            'csrr t1,pmpcfg0', 'bne t1,s2,fail', 'addi t0,s0,16',
            'csrw pmpaddr0,t0', 'csrr t1,pmpaddr0', 'bne t1,s0,fail',
            'csrw pmpaddr1,t0', 'csrr t1,pmpaddr1', 'bne t1,s1,fail']
    mutant = body.copy()
    mutant[11] = 'beq t1,s0,fail'
    yield 'locked_tor', body, mutant, {'cg_pmp.cp_pmp_priority_lock_scenario.locked_TOR_protects_lower_bound':
        'locked TOR entry 1 freezes the independently programmed pmpaddr0 lower bound'}, 0x3b0, [0x20000000]

    for name, address, access, value, targets in [
        ('clint_alias', 0x02010000, 'msip', 1, [
            'cp_region_window.control_0x02010000',
            'cross_window_boundary_access.control_0x02010000_x_start_base_x_R',
            'cross_window_boundary_access.control_0x02010000_x_start_base_x_W',
            'cp_boundary_class.start_base']),
        ('plic_priority', 0x0c000004, 'priority', 5, []),
    ]:
        body = [f'li s0,{address:#x}', f'li s1,{value}', 'sw s1,0(s0)', 'fence iorw,iorw',
                'read_set: lw s2,0(s0)', 'sw zero,0(s0)', 'fence iorw,iorw',
                'read_clear: lw s2,0(s0)', 'bnez s2,fail', 'sw s1,0(s0)', 'fence iorw,iorw',
                'read_rearm: lw s2,0(s0)', 'sw zero,0(s0)', 'fence iorw,iorw',
                'read_final: lw s2,0(s0)', 'bnez s2,fail', 'bne s3,s1,fail', 'bne s4,s1,fail']
        body[4] = 'read_set: lw s3,0(s0)'
        body[11] = 'read_rearm: lw s4,0(s0)'
        mutant = body.copy()
        mutant[-1] = 'beq s4,s1,fail'
        contract = f'WT {access} at {address:#x} reads {value},0,{value},0 after set/clear/rearm/clear'
        yield name, body, mutant, {'cg_memory_map.' + x: contract for x in targets}, {
            'read_set': 'x19', 'read_clear': 'x18', 'read_rearm': 'x20', 'read_final': 'x18'}, [value,0,value,0]


def run_case(out, index, name, body, targets):
    test = R.sc.prior.make_test(out, name, body, list(targets))
    if test['compile_returncode']:
        return test
    test['simulator'] = str(HARNESS)
    test['spike_command'].insert(-1, '--pmpregions=8')
    return R.fp.run((index, test))


def additional_programs():
    body = ['la t0,handler', 'csrw mtvec,t0', 'trap_pc: ecall', 'j fail',
            '.balign 4', 'handler:', 'csrr t1,mcause', 'li t2,11', 'bne t1,t2,fail',
            'csrr t1,mepc', 'la t2,trap_pc', 'bne t1,t2,fail', 'csrr t1,mtval', 'bnez t1,fail']
    mutant = [line.replace('bnez t1,fail', 'beqz t1,fail') for line in body]
    yield 'm_ecall_context', body, mutant, {b: 'ECALL from M selects M handler, mcause=11, mepc=ECALL PC and mtval=0'
        for b in ('cg_exception.cp_cause.cause11_ecall_M', 'cg_exception.cp_ecall_source.M',
                  'cg_exception.cp_tval_contract_scenario.ECALL_0', 'cg_exception.cross_ecall_source_target.M_x_M',
                  'cg_trap_context.cp_tval_payload_class.zero')}, 0x343, [0]

    body = ['la t0,handler', 'csrw mtvec,t0', 'trap_pc: .2byte 0x6101', 'j fail',
            '.balign 4', 'handler:', 'csrr t1,mcause', 'li t2,2', 'bne t1,t2,fail',
            'csrr t1,mepc', 'la t2,trap_pc', 'bne t1,t2,fail']
    mutant = body[:-1] + ['beq t1,t2,fail']
    yield 'compressed_addi16sp_zero', body, mutant, {
        'cg_compressed.cross_c_alu_imm.c_addi16sp_x_zero':
        'Diagnostic only: reserved encoding 0x6101 must trap at its own PC'}, 0x342, [2]

    # Each byte is initialized in M mode. Only the individual loads execute with
    # MPRV and MPP=S. Entry 0 stays OFF and supplies the lower bound of entry 1.
    body = ['la t0,handler', 'csrw mtvec,t0', 'li s0,0x80008000',
            'li t0,0x5a', 'sb t0,-1(s0)', 'sb t0,0(s0)', 'sb t0,15(s0)', 'sb t0,16(s0)',
            'srli t0,s0,2', 'csrw pmpaddr0,t0', 'addi t0,t0,4', 'csrw pmpaddr1,t0',
            'li t0,0x8900', 'csrw pmpcfg0,t0', 'li s1,0x1800', 'li s2,0x20800', 'li s3,0x20000']
    for offset, label in [(0,'inside_lower'),(15,'inside_upper'),(-1,'outside_lower'),(16,'outside_upper')]:
        body += ['csrc mstatus,s1', 'csrs mstatus,s2', f'{label}: lbu t1,{offset}(s0)',
                 'csrc mstatus,s3']
        if label.startswith('inside'):
            body += ['li t2,0x5a', 'bne t1,t2,fail']
        else:
            body += ['j fail', f'resume_{label}:']
    body += ['j done', '.balign 4', 'handler:', 'csrc mstatus,s3',
             'csrr t1,mcause', 'li t2,5', 'bne t1,t2,fail', 'csrr t1,mepc', 'la t2,outside_lower',
             'bne t1,t2,upper_fault', 'la t2,resume_outside_lower', 'j resume',
             'upper_fault: la t2,outside_upper', 'bne t1,t2,fail', 'la t2,resume_outside_upper',
             'resume: jr t2', 'done:']
    mutant = [line.replace('li t2,5', 'li t2,7') for line in body]
    # The negative control stops at the first deny, by design.
    yield 'locked_tor_edges', body, mutant, {}, None, []


def focused_retries():
    # Keep the locked read-only range away from executing code and tohost.
    name, body, mutant, targets, addr, _ = next(p for p in programs() if p[0] == 'locked_tor')
    move = lambda asm: [line.replace('0x20000000','0x20002000').replace('0x20000400','0x20002400') for line in asm]
    yield name + '_data_range', move(body), move(mutant), targets, addr, [0x20002000]

    body = ['la t0,handler', 'csrw mtvec,t0', 'trap_pc: ecall', 'j fail',
            '.balign 4', 'handler:', 'read_cause: csrr t1,mcause', 'read_epc: csrr s0,mepc',
            'read_tval: csrr s1,mtval', 'la t0,trap_pc', 'bne t0,s0,fail',
            'li t2,11', 'bne t1,t2,fail']
    mutant = body[:-2] + ['li t2,9', 'bne t1,t2,fail']
    contract = 'ECALL executed in M, reaches M handler with cause 11 and EPC equal to the ECALL PC. Excludes the independently recorded tval failure.'
    yield 'm_ecall_cause_epc', body, mutant, {b: contract for b in
        ('cg_exception.cp_cause.cause11_ecall_M','cg_exception.cp_ecall_source.M',
         'cg_exception.cross_ecall_source_target.M_x_M')}, {'read_cause':'x6','read_epc':'x8'}, [11,'trap_pc']

    body = ['csrr s0,mstatus', 'li t0,0x1800', 'li t1,0x1000', 'csrc mstatus,t0',
            'csrs mstatus,t1', 'read_mpp: csrr t2,mstatus', 'and t2,t2,t0',
            'csrw mstatus,s0', 'beq t2,t1,fail']
    mutant = body[:-1] + ['bne t2,t1,fail']
    yield 'mpp_reserved_probe', body, mutant, {}, {'read_mpp':'x7'}, []


MISA_REQUIRED = (2 << 62) | sum(1 << (ord(c)-ord('A')) for c in 'ABCDFIMSU')


def independent_readback(mode, observed, expected, privileges=None):
    if mode == 'independent_rvfi_warl_readback':
        return (len(observed) == 2 and all(len(x) == 1 and x[0] is not None for x in observed)
                and observed[0] == observed[1]
                and observed[0][0] & ((3 << 62) | MISA_REQUIRED) == MISA_REQUIRED)
    return bool(expected and observed == expected and
                (mode != 'independent_rvfi_trap_cause_epc' or privileges == [[3],[3]]))


def closure_programs():
    yield next(p for p in focused_retries() if p[0] == 'm_ecall_cause_epc')
    body = ['read_before: csrr s0,misa', 'li t0,4', 'csrc misa,t0',
            'read_after: csrr s1,misa', f'li t1,{MISA_REQUIRED:#x}',
            'and t2,s0,t1', 'bne t2,t1,fail', 'bne s0,s1,fail']
    mutant = body[:-1] + ['beq s0,s1,fail']
    yield ('misa_fixed_wt', body, mutant, {'cg_csr.cp_id_csr.misa':
        'WT MISA reports RV64 plus A/B/C/D/F/I/M/S/U and ignores an attempted clear of C'},
        {'read_before':'x8','read_after':'x9'}, [])


def boundary_programs():
    for label, address, load, store in [
        ('middle', 0x02010800, 'lwu', 'sw'),
        ('end_minus_1', 0x02010fff, 'lbu', 'sb'),
    ]:
        body = ['li s0,0x02000000', 'li t0,1', 'sw t0,0(s0)', 'fence iorw,iorw',
                f'li s1,{address:#x}', 'li t1,0xff', f'{store} t1,0(s1)', 'fence iorw,iorw',
                f'check_reserved: {load} s2,0(s1)', 'check_msip: lw s3,0(s0)',
                'sw zero,0(s0)', 'fence iorw,iorw', 'check_clear: lw s4,0(s0)',
                'bne s3,t0,fail', 'bnez s4,fail', 'bnez s2,fail']
        mutant = body[:-1] + ['beqz s2,fail']
        contract = f'WT CLINT reserved offset at {address:#x} reads 0 after a nonzero write and leaves the real MSIP set until explicit clear'
        targets = {b:contract for b in
            (f'cg_memory_map.cp_boundary_class.{label}',
             f'cg_memory_map.cross_window_boundary_access.control_0x02010000_x_{label}_x_R',
             f'cg_memory_map.cross_window_boundary_access.control_0x02010000_x_{label}_x_W')}
        yield 'clint_reserved_' + label, body, mutant, targets, {
            'check_reserved':'x18','check_msip':'x19','check_clear':'x20'}, [0,1,0]

    for op, raw in [('slli',0x0402),('srli',0x8001),('srai',0x8401)]:
        body = ['li s0,0x1234', f'.2byte {raw:#x}', 'li t0,0x1234', 'bne s0,t0,fail']
        mutant = body[:-1] + ['beq s0,t0,fail']
        yield 'compressed_zero_' + op, body, mutant, {
            f'cg_compressed.cross_c_alu_imm.c_{op}_x_zero':
            f'Raw compressed {op} shamt=0 preserves x8=0x1234 and continues without a trap'}, None, []


def reads(row, file, addr):
    symbols = R.fp.m.symbols(Path(row['elf']))
    trace, _ = R.fp.parse(Path(row['directory']) / file, symbols['tohost'])
    if isinstance(addr, dict):
        return [[x['privilege'] if reg == 'privilege' else x['writes'].get(reg)
                 for x in trace if int(x['pc'],16) == symbols[label]]
                for label, reg in addr.items()]
    return csr_reads(trace, addr)


def main():
    out = Path(sys.argv[1]).resolve()
    out.mkdir()
    R.fp.m.O = out
    shutil.copy2(BASE / 'test.ld', out / 'test.ld')
    shutil.copy2(OUT / 'frozen_policy.tsv', out / 'frozen_policy.tsv')
    pins = json.loads((OUT / 'protected_sha256.json').read_text())
    if len(sys.argv) >= 3:
        previous = Path(sys.argv[2]).resolve()
        seed_files = [previous / 'observed.dat', previous / 'validated.dat']
        previous_summary = json.loads((previous/'summary.json').read_text())
        expected_before = previous_summary['after']
        suites = {'focused': focused_retries, 'closure': closure_programs, 'boundary': boundary_programs}
        cases = suites[sys.argv[3]]() if len(sys.argv) == 4 else additional_programs()
    else:
        seed_files = [SEED / 'observed.dat', SEED / 'adjudicated/validated.dat']
        expected_before = [1651,1396]
        cases = programs()
    pins.update({str(p): sha(p) for p in seed_files})
    assert all(sha(p) == h for p, h in pins.items())
    build_dep = SIM.with_name(SIM.name + '__ver.d')
    linked_dep = C / 'work-ver-cov-scoped-hpdcfg/Variane_testharness__ver.d'
    for dep in (build_dep, linked_dep):
        source = dep.read_text()
        assert 'core/include/cv64a6_imafdc_sv39_config_pkg.sv' in source
        assert 'core/include/cv64a6_imafdc_sv39_hpdcache_config_pkg.sv' not in source
    obs, val = [R.cp.native(p.read_bytes()) for p in seed_files]
    ids = {k: R.sc.prior.bin_id(k) for k in obs}
    scope = {r['bin'] for r in rows(out / 'frozen_policy.tsv') if r['decision'] == 'include'}
    assert len(ids) == len(set(ids.values())) == 2219 and obs.keys() == val.keys()
    assert scope <= set(ids.values()) and len(scope) == 2020

    def score():
        assert all(not val[k] or obs[k] for k in ids)
        return [sum(bool(d[k]) for k,b in ids.items() if b in scope) for d in (obs,val)]

    before = score()
    assert before == expected_before
    provenance, results = [], []
    for i, (name, body, mutant, targets, addr, expected) in enumerate(cases):
        assert set(targets) <= scope
        pos = run_case(out, 2*i, name, body, targets)
        neg = run_case(out, 2*i+1, name + '_negative', mutant, targets)
        check = {}
        if addr is not None and pos.get('strict_first_tohost') and neg.get('strict_first_tohost'):
            for file in ('trace_rvfi_hart_00.dasm', 'spike.log'):
                check[file] = {role: reads(row, file, addr) for role, row in [('positive',pos),('negative',neg)]}
        if isinstance(addr, dict):
            sym = R.fp.m.symbols(Path(pos['elf']))
            expected = [[sym[value] if isinstance(value,str) else value] for value in expected]
            mode = ('independent_rvfi_trap_cause_epc' if name == 'm_ecall_cause_epc'
                    else 'diagnostic_rvfi_mstatus' if name == 'mpp_reserved_probe'
                    else 'independent_rvfi_mmio_readback')
            rtl = check.get('trace_rvfi_hart_00.dasm', {})
            privileges = {}
            if name == 'm_ecall_cause_epc':
                privileges = {
                    role: reads(row, 'trace_rvfi_hart_00.dasm', {'trap_pc':'privilege','read_cause':'privilege'})
                    for role,row in [('positive',pos),('negative',neg)]}
                check['rtl_source_and_handler_privileges'] = privileges
                check['tval_observed_not_credited'] = {
                    file: {role: reads(row, file, 0x343) for role,row in [('positive',pos),('negative',neg)]}
                    for file in ('trace_rvfi_hart_00.dasm', 'spike.log')}
            if name == 'misa_fixed_wt':
                mode = 'independent_rvfi_warl_readback'
                expected = {'required_bits': hex(MISA_REQUIRED), 'readback_unchanged': True}
            observed = rtl.get('positive', [])
            passed = (independent_readback(mode, observed, expected, privileges.get('positive'))
                      and observed == rtl.get('negative') and privileges.get('positive') == privileges.get('negative')
                      and pos['strict_first_tohost'][0] == 1 and neg['strict_first_tohost'][0] == 3)
        else:
            mode = 'strict_spike'
            read_ok = addr is None or bool(check) and all(
                v['positive'] == v['negative'] == expected for v in check.values())
            passed = (read_ok and pos.get('strict_pass') and pos.get('strict_first_tohost') == [1,1]
                      and neg.get('strict_first_tohost') == [3,3])
        allowed = {'DEV_074_ECALL_TVAL'} if name == 'm_ecall_cause_epc' else set()
        passed = bool(passed and pos.get('dut_completion') and set(pos.get('deviations', [])) <= allowed)
        pos['oracle'] = dict(mode=mode, passed=passed, readbacks=check, expected=expected)
        pos['target_contracts'] = targets
        pos['target_hits'] = {}
        if pos.get('coverage_eligible'):
            raw = Path(pos['coverage_output'])
            hits = R.cp.native(raw.read_bytes())
            assert hits.keys() == obs.keys()
            raw_hash = sha(raw)
            for k,n in hits.items():
                if not n or ids[k] not in scope:
                    continue
                b = ids[k]
                if b in targets:
                    pos['target_hits'][b] = n
                observed = not obs[k]
                validated = bool(passed and b in targets and not val[k] and name != 'compressed_addi16sp_zero')
                if observed or validated:
                    provenance.append(dict(bin=b, observed_delta=int(observed), validated_delta=int(validated),
                        test=name, count=n, oracle=mode if validated else '',
                        contract=targets.get(b,'') if validated else '', elf_sha256=pos['elf_sha256'],
                        coverage_path=str(raw), coverage_sha256=raw_hash, negative_dir=neg.get('directory','')))
                obs[k] += n
                if validated:
                    val[k] += n
        results.extend([pos,neg])
        R.fp.m.save(out/'results.json',results)
        print(name,pos.get('strict_first_tohost'),neg.get('strict_first_tohost'),bool(passed),
              len(pos['target_hits']),score(),flush=True)
    R.sc.write_native(out/'observed.dat',obs)
    R.sc.write_native(out/'validated.dat',val)
    if provenance:
        write(out/'new_hits.tsv',provenance)
    write(out/'remaining.tsv',[dict(bin=b,observed_count=obs[k],validated_count=val[k])
        for k,b in sorted(ids.items(),key=lambda kv:kv[1]) if b in scope and not val[k]])
    assert all(sha(p) == h for p,h in pins.items())
    R.fp.m.save(out/'summary.json',dict(before=before,after=score(),scope=len(scope),native=len(ids),
        seed_sha256={str(p): pins[str(p)] for p in seed_files}, sim_sha256=sha(HARNESS),
        wt_reference_sha256=sha(SIM)))


if __name__ == '__main__':
    main()
