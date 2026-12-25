#!/usr/bin/env python3
"""Package the pre-FP traditional checkpoint without changing prior evidence."""
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import zipfile

F = Path.home() / 'fusiondv-cva6-integration-v110'
C = Path.home() / 'riscv-tools/cva6-pulp-v1.0.0'
OLD = F / 'reports/scope_continue_20261104'
E0 = F / 'experiments/e0_fresh_20261028/E0_arch_atomic_replay_v1'
OUT = F / 'reports/C70_traditional_20261105.zip'
E0_SHA = '0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836'
COVER = re.compile(rb"^C '(.*)' (\d+)$")
SOURCE_SUFFIXES = {'.py', '.sv', '.svh', '.S', '.ld', '.cpp', '.h'}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def read_json(path):
    return json.loads(path.read_text())


def cmd(*args, cwd=F):
    return subprocess.check_output(args, cwd=cwd, stderr=subprocess.STDOUT).decode()


def native(data):
    rows = {}
    for line in data.splitlines():
        if match := COVER.fullmatch(line):
            key, count = match.groups()
            assert key not in rows
            rows[key] = int(count)
    return rows


def main():
    if OUT.exists():
        raise FileExistsError(OUT)
    frozen = E0 / 'e0_observed_plus_validated_arch.dat'
    assert sha(frozen.read_bytes()) == E0_SHA
    rows = read_json(OLD / 'final_results.json')
    pins = read_json(OLD / 'protected_sha256.json')
    pins.update(read_json(OLD / 'harness/pins.json'))
    for name, expected in pins.items():
        assert sha(Path(name).read_bytes()) == expected, name
    observed = native((OLD / 'cumulative_scoped_observed.dat').read_bytes())
    validated = native((OLD / 'cumulative_scoped_validated.dat').read_bytes())
    assert observed.keys() == validated.keys() and len(observed) == 2219
    with tempfile.TemporaryDirectory(dir=OUT.parent) as temp:
        candidate = Path(temp) / OUT.name
        manifest = {}
        with zipfile.ZipFile(candidate, 'x', zipfile.ZIP_DEFLATED) as z:
            def add(name, data):
                assert name not in manifest, name
                manifest[name] = sha(data)
                z.writestr(name, data)

            def include(path, name):
                add(name, path.read_bytes())

            def write_json(name, data):
                add(name, (json.dumps(data, indent=2, sort_keys=True) + '\n').encode())

            for path in sorted(OLD.iterdir()):
                if path.is_file() and path.suffix in {'.json', '.tsv', '.dat', '.md', '.patch'}:
                    include(path, 'scope/' + path.name)
            for name in ('manifest.json', 'inventory.json', 'results.json', 'e0_baseline_manifest.json',
                         frozen.name):
                include(E0 / name, 'frozen_e0/' + name)
            for name in ('Variane_native_signature', 'ariane_tb_native_signature.cpp',
                         'ariane_tb_diag.cpp', 'pins.json', 'native_signature_build.log'):
                include(OLD / 'harness' / name, 'harness/' + name)
            sources = {}
            for root, prefix, dirs in ((F, 'fusiondv', ('src', 'tools', 'tests')),
                                       (C, 'cva6', ('src',))):
                for folder in dirs:
                    for p in sorted((root / folder).rglob('*')):
                        if p.is_file() and not p.is_symlink() and p.suffix in SOURCE_SUFFIXES:
                            name = f'{prefix}/{p.relative_to(root)}'
                            include(p, 'source/' + name)
                            sources[name] = manifest['source/' + name]
            for p in sorted((C / 'core/include').glob('*config_pkg.sv')):
                include(p, 'source/cva6/' + str(p.relative_to(C)))
            for p in (C / 'core/include/ariane_pkg.sv', C / 'core/csr_regfile.sv',
                      C / 'Makefile.coverage.local', F / 'Makefile', F / 'fusiondv.py'):
                include(p, 'source/' + ('cva6/' if C in p.parents else 'fusiondv/') + p.name)
            write_json('source_manifest.json', {
                'scope': 'Current WSL source capture. Historical execution is pinned by actual harness and artifact hashes.',
                'fusiondv_git': None, 'cva6_head': cmd('git', 'rev-parse', 'HEAD', cwd=C).strip(),
                'cva6_submodules': cmd('git', 'submodule', 'status', '--recursive', cwd=C),
                'file_hashes': sources,
            })
            for root, prefix in ((C, 'cva6'), (C / 'verif/sim/dv', 'dv')):
                for option, label in (([], 'working'), (['--cached'], 'staged')):
                    add(f'source/{prefix}_{label}.patch', cmd('git', 'diff', *option, cwd=root).encode())
            write_json('capture_environment.json', {
                'scope': 'Capture-time resources and tools. Historical CPU/RAM allocation and actual cycles were not reconstructed.',
                'kernel': cmd('uname', '-srmo').strip(), 'available_cpu': int(cmd('nproc')),
                'memory': cmd('free', '-b'), 'verilator': cmd('verilator', '--version').strip() if shutil.which('verilator') else None,
                'gcc': cmd('riscv64-unknown-elf-gcc', '--version').splitlines()[0],
                'spike_sha256': sha((Path.home() / 'riscv-tools/cva6-pulp-v2/tools/spike/bin/spike').read_bytes()),
                'seed': 20261028, 'test_cycle_cap': 200000, 'worker_cap': 2,
            })
            merged = set()
            passed = set()
            history = []
            run_inventory = []
            for i, row in enumerate(rows):
                elf_hash = row['elf_sha256']
                elf_name = f'elf/{elf_hash}.elf'
                if elf_name not in manifest:
                    include(Path(row['elf']), elf_name)
                    assert manifest[elf_name] == elf_hash
                record = {'row': i, 'elf': elf_name}
                checkpoint = Path(row['directory']).parent / 'checkpoint.json' if row.get('directory') else None
                if checkpoint and checkpoint.is_file():
                    record['checkpoint'] = f'checkpoints/{i}.json'
                    include(checkpoint, record['checkpoint'])
                before = len(merged), len(passed)
                if row.get('coverage_eligible'):
                    record['coverage'] = f'native_runs/{i}.dat'
                    data = Path(row['coverage_output']).read_bytes()
                    add(record['coverage'], data)
                    bins = native(data)
                    assert bins.keys() == observed.keys(), i
                    hits = {k for k, count in bins.items() if count}
                    merged.update(hits)
                    if row.get('validated_eligible'):
                        passed.update(hits)
                run_inventory.append(record)
                history.append({
                    'row': i, 'origin': row['origin'], 'validation': row['validation'],
                    'dut_seconds': row.get('dut', {}).get('seconds', row.get('seconds')),
                    'spike_seconds': row.get('spike', {}).get('seconds'),
                    'observed_new': len(merged) - before[0], 'validated_new': len(passed) - before[1],
                    'observed_total': len(merged), 'validated_total': len(passed),
                })
            assert merged == {k for k, v in observed.items() if v}
            assert passed == {k for k, v in validated.items() if v}
            write_json('run_inventory.json', run_inventory)
            write_json('coverage_history.json', {
                'ordering': 'Archived final_results row order. Reconstruction for provenance, not a chronological plateau experiment.',
                'runs': history,
            })
            z.writestr('SHA256.json', json.dumps(manifest, indent=2, sort_keys=True) + '\n')
        with zipfile.ZipFile(candidate) as z:
            assert all(sha(z.read(name)) == expected for name, expected in manifest.items())
        assert sha(frozen.read_bytes()) == E0_SHA
        candidate.chmod(0o444)
        os.link(candidate, OUT)
    print(sha(OUT.read_bytes()), OUT, len(manifest), 'verified files')


if __name__ == '__main__':
    main()
