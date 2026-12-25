from pathlib import Path
import subprocess, shlex
root = Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
out = Path.home()/'fusiondv-cva6-integration-v110/experiments/atomic_arch_20261027'
src = (root/'corev_apu/tb/ariane_tb.cpp').read_text()
src = src.replace('bool verbose;', 'bool verbose = false;').replace('bool perf;', 'bool perf = false;')
src = src.replace('  while (!dtm->done() && !jtag->done() && !(top->exit_o & 0x1)) {', '''  fprintf(stderr, "DIAG initial dtm_done=%d jtag_done=%d exit_o=%x cycles=%lu\\n", dtm->done(), jtag->done(), top->exit_o, main_time);
  while (!dtm->done() && !jtag->done() && !(top->exit_o & 0x1) && main_time < max_cycles && !Verilated::gotFinish()) {''')
src = src.replace('  if (dtm->exit_code()) {', '''  if (getenv("SIG_START") && getenv("SIG_END")) {
    uint64_t a = strtoull(getenv("SIG_START"), nullptr, 0);
    uint64_t b = strtoull(getenv("SIG_END"), nullptr, 0);
    if (a >= 0x80000000 && b > a && b < 0x81000000) {
      FILE *sig = fopen("dut.signature", "w");
      unsigned char *mem = reinterpret_cast<unsigned char *>(MEM);
      for (uint64_t i=a; i<b; i+=4) {
        uint32_t val; memcpy(&val, mem+i-0x80000000, 4);
        fprintf(sig, "%08x\\n", val);
      }
      fclose(sig);
    }
  }
  top->final();
  fprintf(stderr, "DIAG final dtm_done=%d jtag_done=%d exit_o=%x cycles=%lu\\n", dtm->done(), jtag->done(), top->exit_o, main_time);
  if (main_time <= 10 || main_time >= max_cycles || (!(top->exit_o & 1) && !dtm->done())) {
    fprintf(stderr, "INVALID_COMPLETION: no validated DUT completion\\n");
    return 124;
  }
  if (dtm->exit_code()) {''')
p = out/'ariane_tb_diag.cpp'; p.write_text(src)
build = root/'work-ver'
cmd = subprocess.check_output(['make','-n','-B','-f','Variane_testharness.mk','ariane_tb.o','VM_USER_DIR=../corev_apu/tb'],cwd=build,text=True).splitlines()[0]
args=shlex.split(cmd)
args[args.index('-o')+1]=str(out/'ariane_tb_diag.o'); args[-1]=str(p)
with (out/'diagnostic_build.log').open('w') as log:
    subprocess.run(args,cwd=build,stdout=log,stderr=subprocess.STDOUT,check=True)
    objs=['SimDTM.o','SimJTAG.o','msim_helper.o','remote_bitbang.o','verilated.o','verilated_dpi.o','verilated_vpi.o','verilated_threads.o','Variane_testharness__ALL.a']
    spike=Path.home()/'riscv-tools/cva6-pulp-v2/tools/spike/lib'
    subprocess.run(['g++',str(out/'ariane_tb_diag.o'),*objs,'-L'+str(spike),'-Wl,-rpath,'+str(spike),'-lfesvr','-lriscv','-lpthread','-o',str(out/'Variane_diagnostic')],cwd=build,stdout=log,stderr=subprocess.STDOUT,check=True)
elf=Path.home()/'fusiondv-cva6-integration-v110/experiments/archtest_atomic_01/run/directed_asm_tests/amoadd.w-01.o'
run=out/'diagnostic_run'; run.mkdir(exist_ok=True)
with (out/'diagnostic.log').open('w') as log:
    import os
    r=subprocess.run([str(out/'Variane_diagnostic'),'--max-cycles=20000','+debug_disable=1',str(elf),'+tohost_addr=80002000'],env={**os.environ,'SIG_START':'0x80004000','SIG_END':'0x80004860'},cwd=run,stdout=log,stderr=subprocess.STDOUT,timeout=60)
print('diagnostic return',r.returncode)
print((out/'diagnostic.log').read_text()[-5000:])
