"""Build a separate HPDcache binary with one worker, then run an isolated smoke."""
import os
from pathlib import Path
import re
import shlex
import subprocess
import sys

from audit import C, sha
from oracle import R


def main():
    out, elf = map(lambda p: Path(p).resolve(), sys.argv[1:])
    out.mkdir()
    old = C / 'work-ver-cov'
    line = next(line for line in (old / 'Variane_testharness__verFiles.dat').read_text().splitlines() if line.startswith('C '))
    args = shlex.split(line[3:-1])
    # The metadata flattens the two originally quoted option values.
    for flag, stop in (('-LDFLAGS', '-CFLAGS'), ('-CFLAGS', '--cc')):
        start, end = args.index(flag) + 1, args.index(stop)
        args[start:end] = [' '.join(args[start:end]).replace('-I../corev_apu', f'-I{C}/corev_apu')]
    start = args.index('--exe') + 1
    end = args.index('-f', start)
    args[start:end] = [str(C / name) for name in args[start:end]]
    args[args.index('--Mdir') + 1] = str(out)
    verilator = C.parent / 'tools/verilator-v5.052/bin/verilator'
    flist = (C / 'core/Flist.cva6').read_text()
    env = {**os.environ, 'CVA6_REPO_DIR': str(C), 'TARGET_CFG': 'cv64a6_imafdc_sv39_hpdcache',
           'HPDCACHE_DIR': str(C/'core/cache_subsystem/hpdcache'),
           'HPDCACHE_TARGET_CFG': str(C/'core/include/cva6_hpdcache_default_config_pkg.sv')}
    variables = sorted(set(re.findall(r'\$\{(\w+)\}', flist)))
    command = [str(verilator), *args]
    R.fp.m.save(out/'command.json', dict(command=command, env={k: env.get(k) for k in variables},
                                         elf=str(elf), elf_sha256=sha(elf)))
    with (out/'verilator.log').open('w') as log:
        subprocess.run(command, cwd=C, env=env, stdout=log, stderr=subprocess.STDOUT, check=True)
    dep = (out/'Variane_testharness__ver.d').read_text()
    assert 'core/include/cv64a6_imafdc_sv39_hpdcache_config_pkg.sv' in dep
    assert 'core/include/cv64a6_imafdc_sv39_config_pkg.sv' not in dep
    with (out/'build.log').open('w') as log:
        subprocess.run(['make','-j1','-f','Variane_testharness.mk'], cwd=out,
                       stdout=log, stderr=subprocess.STDOUT, check=True)
    R.fp.m.O = out
    binary = out/'Variane_testharness'
    test = dict(name='hpdcache_ram_amo_smoke', target=[], origin='POST_E0_DIRECTED', cases=[],
                elf=str(elf), elf_sha256=sha(elf), simulator=str(binary),
                spike_command=[str(R.fp.m.SPIKE),'-l','--log-commits','--isa=rv64gc',str(elf)])
    result = R.fp.run((0,test))
    R.fp.m.save(out/'smoke.json', dict(result=result, binary_sha256=sha(binary), dependency_sha256=sha(out/'Variane_testharness__ver.d')))


if __name__ == '__main__':
    main()
