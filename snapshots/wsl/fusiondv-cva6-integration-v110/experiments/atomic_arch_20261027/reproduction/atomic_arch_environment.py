from pathlib import Path
import json,hashlib,subprocess,struct,platform,importlib.metadata as md
o=Path.home()/'fusiondv-cva6-integration-v110/experiments/atomic_arch_20261027';r=Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def segments(p):
    data=p.read_bytes();off=struct.unpack_from('<Q',data,32)[0];step,count=struct.unpack_from('<HH',data,54);result=[]
    for i in range(count):
        t,fl,offset,va,pa,fs,ms,align=struct.unpack_from('<IIQQQQQQ',data,off+i*step)
        if t==1:result.append({'physical_address':pa,'memory_size':ms,'file_size':fs,'sha256':hashlib.sha256(data[offset:offset+fs]).hexdigest()})
    return result
a=o/'amo_single/asm_test/riscv_amo_single_program_test_0';b=o/'amo_single_replay/asm_test/riscv_amo_single_program_test_0'
replay={'seed':20261026,'asm_sha256':[sha(a.with_suffix('.S')),sha(b.with_suffix('.S'))],'elf_sha256':[sha(a.with_suffix('.o')),sha(b.with_suffix('.o'))],'flat_binary_sha256':[sha(a.with_suffix('.bin')),sha(b.with_suffix('.bin'))],'loaded_segments_equal':segments(a.with_suffix('.o'))==segments(b.with_suffix('.o')),'note':'Full ELF hash can vary due to non-loadable metadata. Dedup uses ASM/config and exact ELF hashes, with executable bytes recorded separately.'}
replay['asm_identical']=len(set(replay['asm_sha256']))==1
(o/'seed_replay.json').write_text(json.dumps(replay,indent=2)+'\n')
env={'python':platform.python_version(),'machine':platform.platform(),'gcc_version':subprocess.check_output(['riscv64-unknown-elf-gcc','--version'],text=True).splitlines()[0],'CVA6_git_commit':subprocess.check_output(['git','-C',str(r),'rev-parse','HEAD'],text=True).strip()}
for p in ('pyvsc','pyboolector','bitstring','PyYAML'):
    try:env[p]=md.version(p)
    except md.PackageNotFoundError:pass
for p in [Path('/usr/bin/riscv64-unknown-elf-gcc'),Path.home()/'riscv-tools/cva6-pulp-v2/tools/spike/bin/spike',Path.home()/'riscv-tools/cva6-pulp-v2/tools/spike/lib/libfesvr.so']:
    env[str(p)]=sha(p)
(o/'environment.json').write_text(json.dumps(env,indent=2)+'\n')
snapshot=o/'config_snapshot';snapshot.mkdir(exist_ok=True)
for p in (r/'core/include/cv64a6_imafdc_sv39_config_pkg.sv',r/'verif/tests/testlist_riscv-arch-test-cv64a6_imafdc_sv39.yaml',r/'verif/tests/riscv-arch-test/riscv-test-suite/env/arch_test.h',r/'verif/tests/riscv-arch-test/riscv-target/spike/model_test.h',r/'verif/tests/riscv-arch-test/riscv-target/spike/link.ld'):
    (snapshot/p.name).write_bytes(p.read_bytes())
print(json.dumps({'asm_identical':replay['asm_identical'],'loaded_segments_equal':replay['loaded_segments_equal'],'elf_identical':len(set(replay['elf_sha256']))==1,'python':env['python'],'gcc':env['gcc_version']},indent=2))
