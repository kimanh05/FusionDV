import json,glob,collections,sys,gzip,re
from pathlib import Path
R=Path('/home/kiman/fusiondv-r7-wip')
sys.path.insert(0,str(R/'fusiondv-cva6-integration-v110/tools'))
sys.dont_write_bytecode=True
import cva6_oracle as o
def runs():
    return [json.loads(Path(p).read_text()) for p in sorted(glob.glob(str(R/'r7/audit/*/summary.json')))]
table=json.load(open(R/'r7/provenance/oracle_classes.json'))
led=json.load(open(R/'r7/audit_result/ledger.json'))
base=json.load(open(R/'r7/boot_baseline/hits.json'))
