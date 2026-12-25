from pathlib import Path
import subprocess,shlex
r=Path.home()/'riscv-tools/cva6-pulp-v1.0.0';o=Path.home()/'fusiondv-cva6-integration-v110/experiments/atomic_arch_20261027';b=r/'work-ver-cov'
s=(o/'ariane_tb_diag.cpp').read_text().replace('#include "verilated.h"','#include "verilated.h"\n#include "verilated_cov.h"')
s=s.replace('  top->final();','  top->final();\n  VerilatedCov::write("logs/round1b/coverage_smoke.dat");')
s=s.replace('  jtag = new remote_bitbang_t(rbb_port);','  Verilated::threadContextp()->threads(1);\n  Verilated::randSeed(random_seed);\n  Verilated::randReset(0);\n  jtag = new remote_bitbang_t(rbb_port);')
s=s.replace('  read_elf(htif_argv[1]);','  fprintf(stderr, "DIAG model_setup_ms=%ld\\n", std::chrono::duration_cast<std::chrono::milliseconds>(std::chrono::high_resolution_clock::now()-t_start).count());\n  read_elf(htif_argv[1]);')
s=s.replace('    if (addr == 0x80000000)\n        read_section_void(addr, (void *) MEM , mem_size);','''    if (addr >= 0x80000000 && len > 0 && (uint64_t)addr + len <= 0x90000000) {
      read_section_void(addr, reinterpret_cast<unsigned char *>(MEM) + addr - 0x80000000, len);
    } else {
      fprintf(stderr, "UNSUPPORTED ELF segment addr=%llx length=%lld\\n", addr, len);
      return 125;
    }''')
p=o/'ariane_tb_native_signature.cpp';p.write_text(s)
cmd=subprocess.check_output(['make','-n','-B','-f','Variane_testharness.mk','ariane_tb_cov.o'],cwd=b,text=True).splitlines()[0]
args=shlex.split(cmd);args[args.index('-o')+1]=str(o/'ariane_tb_native_signature.o');args[-1]=str(p)
with (o/'native_signature_build.log').open('w') as f:
    subprocess.run(args,cwd=b,stdout=f,stderr=subprocess.STDOUT,check=True)
    objs=['SimDTM.o','SimJTAG.o','msim_helper.o','remote_bitbang.o',*[x.name for x in sorted(b.glob('verilated*.o'))],'Variane_testharness__ALL.a']
    lib=Path.home()/'riscv-tools/cva6-pulp-v2/tools/spike/lib'
    subprocess.run(['g++',str(o/'ariane_tb_native_signature.o'),*objs,'-L'+str(lib),'-Wl,-rpath,'+str(lib),'-lfesvr','-lriscv','-lpthread','-ldl','-o',str(o/'Variane_native_signature')],cwd=b,stdout=f,stderr=subprocess.STDOUT,check=True)
print('Built separate native signature harness; original binary and RTL objects unchanged')
