"""Cascade generation and patched ELF completion gate. Never merges coverage."""
import hashlib,json,os,shutil,subprocess
from pathlib import Path
import cva6_coverage_plan_v114 as p
from fusiondv_release_paths import runtime_profile

def preflight(value):
    if value['id'] != 'CASCADE_CVA6_HANDOFF_V117': raise ValueError('wrong Cascade profile')
    for name,digest in value['pins'].items():
        f=Path(name)
        if not f.is_file() or f.is_symlink() or p.sha(f)!=digest: raise ValueError('Cascade pin changed: '+name)

def command(value,directory,seed):
    if type(seed) is not int or not 1<=seed<=2147483647: raise ValueError('invalid Cascade seed')
    env=os.environ.copy()
    meta=Path(value['root'])
    data=directory.resolve()/'cascade'
    env.update(CASCADE_ENV_SOURCED='yes',CASCADE_META_ROOT=str(meta),
        CASCADE_DESIGN_PROCESSING_ROOT=str(meta/'design-processing'),
        CASCADE_DATADIR=str(data),CASCADE_PATH_TO_FIGURES=str(data/'figures'),
        CASCADE_RISCV_BITWIDTH='64',CASCADE_GCC='riscv64-unknown-elf-gcc',
        CASCADE_OBJDUMP='riscv64-unknown-elf-objdump',FUSIONDV_CASCADE_SEED=str(seed),
        PYTHONPATH=str(meta/'fuzzer'))
    env['PATH']=str(Path(value['spike']).parent)+os.pathsep+env['PATH']
    return [value['python'],str(p.ROOT/'tools/cascade_cva6_handoff_v1.py')],meta,env

def finish(directory,seed):
    source=directory/'cascade'/f'cascade_cva6_seed{seed}_handoff_v1.elf'
    if source.is_symlink() or not source.is_file(): raise ValueError('missing Cascade ELF')
    out=directory/'generated';out.mkdir(exist_ok=False)
    elf=out/'program.elf';shutil.copy2(source,elf)
    # Cascade emits machine code. Preserve a disassembly as the textual program artifact.
    dis=subprocess.run(['riscv64-unknown-elf-objdump','-d',str(elf)],capture_output=True,text=True,check=True,timeout=15)
    (out/'program.S').write_text('# Disassembly of Cascade machine code; not assembly source\n'+dis.stdout)
    value=runtime_profile(json.loads((p.ROOT/'configs/cva6_sequence_cascade_v117.json').read_text()))
    cmd=[value['spike'],'--isa=rv64gc','--pc=0x80000000',str(elf.resolve())]
    with (directory/'spike.log').open('x') as log:
        proc=subprocess.run(cmd,stdout=log,stderr=subprocess.STDOUT,timeout=30)
    if proc.returncode!=0: raise ValueError('patched ELF Spike failed: '+str(proc.returncode))
    evidence=dict(status='SPIKE_COMPLETED',returncode=proc.returncode,command=cmd,
        elf_sha256=p.sha(elf),spike_sha256=p.sha(value['spike']),log_sha256=p.sha(directory/'spike.log'),
        architectural_equivalence='NOT_CHECKED',coverage_merge='NOT_RUN')
    p.write_new(directory/'spike_validation.json',evidence)
    p.write_new(out/'testcase.json',dict(backend='Cascade',seed=seed,source_sha256=p.sha(source),
        spike_validation_sha256=p.sha(directory/'spike_validation.json'),architectural_equivalence='NOT_CHECKED'))

def verify_spike(directory):
    info=json.loads((directory/'spike_validation.json').read_text())
    testcase=json.loads((directory/'generated/testcase.json').read_text())
    value=runtime_profile(json.loads((p.ROOT/'configs/cva6_sequence_cascade_v117.json').read_text()))
    if (testcase['spike_validation_sha256']!=p.sha(directory/'spike_validation.json') or
        info['status']!='SPIKE_COMPLETED' or info['returncode']!=0 or
        info['elf_sha256']!=p.sha(directory/'generated/program.elf') or
        info['spike_sha256']!=p.sha(value['spike']) or info['log_sha256']!=p.sha(directory/'spike.log')):
        raise ValueError('Spike provenance mismatch')
