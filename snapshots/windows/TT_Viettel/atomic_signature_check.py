from pathlib import Path
import runpy,json
c=runpy.run_path(str(Path(__file__).parent/'atomic_arch_campaign.py'),run_name='campaign_library')
o=c['O'];elf=Path.home()/'fusiondv-cva6-integration-v110/experiments/archtest_atomic_01/run/directed_asm_tests/amoadd.w-01.o'
sy,initial=c['elf_info'](elf)
info,sig=c['trace_info'](o/'native_probe/trace_rvfi_hart_00.dasm',initial,sy['begin_signature'],sy['end_signature'])
print(json.dumps(info,indent=2))
print('SPIKE',sig==(o/'spike.signature').read_text().split(),'SRAM',sig==(o/'diagnostic_run/dut.signature').read_text().split())
