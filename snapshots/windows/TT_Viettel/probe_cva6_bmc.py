import sys,subprocess,json
from pathlib import Path
R=Path('/home/kiman/fusiondv-cva6-integration-v110');sys.path.insert(0,str(R))
from src.backends.state.bmcfuzz_adapter_v110 import BMCConfig,probe
cfg=BMCConfig(noop_home='/home/kiman/riscv-tools/rocket-chip-bmc')
def invoke(script,cfg,timeout):return subprocess.run(['bash','-lc',script],capture_output=True,text=True,timeout=timeout)
r=probe(cfg,invoke=invoke);r['scope']='Read-only layout probe using rocket-chip-bmc as explicit candidate NOOP_HOME. No native run; CVA6 port not supplied.'
o=R/'experiments/cva6_closure/audit_campaign_1aab56780ef8/bmc_readiness.json';o.write_text(json.dumps(r,indent=2));print(o.read_text())
