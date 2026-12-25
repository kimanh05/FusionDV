import json,re,subprocess
from pathlib import Path
from fractions import Fraction
R=Path('/home/kiman/fusiondv-cva6-integration-v110');o=R/'experiments/cva6_closure/audit_campaign_1aab56780ef8'
r=json.loads((o/'evidence.json').read_text())['rounds'][0];d=Path(r['dut_result']).parent
print(subprocess.run(['riscv64-unknown-elf-objdump','-d',str(R/'experiments/cva6_closure/orchestrator_v116/campaign_1aab56780ef8_1/generator/generated/program.elf')],capture_output=True,text=True).stdout.split('800003ae:')[1][:650])
for label,path in [('DUT',d/'trace_rvfi_hart_00.dasm'),('Spike',o/'spike_round1.log')]:
 regs={}
 for line in path.read_text().splitlines():
  if re.search(r'0x0*800003(?:ae|c6) \(',line) and 'core' in line and not re.search(r': 3 ',line):print(label,line,{x:regs.get(x) for x in ['f20','f17','f16']})
  for kind,n,value in re.findall(r'\b([xf])\s*(\d+)\s+(0x[\da-f]+)',line):regs[kind+n]=value

def val(x):
 e=(x>>23)&255;m=(x&0x7fffff)|(1<<23);return Fraction(m)*Fraction(2)**(e-127-23)
x=val(0x5ed56107);lo=val(0x4f2543d5);hi=val(0x4f2543d6)
v=dict(source='0x5ed56107',dut='0x4f2543d5',spike='0x4f2543d6',instruction_rm=(0x580a3953>>12)&7,lo_squared_below_source=lo*lo<x,hi_squared_above_source=hi*hi>x,interpretation='For same positive finite source and encoded RUP=3, exact rational squares bracket sqrt between adjacent floats: upper result required. Localized arithmetic evidence, no whole-program equivalence.')
(o/'fsqrt_rational_check.json').write_text(json.dumps(v,indent=2));print(v)
