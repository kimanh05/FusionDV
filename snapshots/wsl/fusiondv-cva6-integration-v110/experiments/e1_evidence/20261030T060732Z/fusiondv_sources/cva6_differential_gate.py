"""Strict ordered bounded commit gate; never authorizes coverage promotion."""
import re, hashlib

def commits(text, spike, start, end):
 rows=[]
 for line in text.splitlines():
  if spike: line=re.sub(r'^core\s+0:\s+', '', line)
  m=re.match(r'[0-3]\s+(0x[0-9a-f]+)\s+\((0x[0-9a-f]+)\)',line)
  if not m: continue
  pc,raw=(int(x,16) for x in m.groups())
  if not start<=pc<end: continue
  writes={k+n:int(v,16) for k,n,v in re.findall(r'\b([xf])\s*(\d+)\s+(0x[0-9a-f]+)',line) if k+n!='x0'}
  rows.append(dict(pc=pc,raw=raw,writes=writes))
 return rows

def validate(dut, spike, *, traps_dut=None, traps_spike=None, provenance_ok=False):
 # Traps must be normalized ordered (pc,cause,tval) records from a proven decoder.
 # Missing fields/decoders cannot be treated as an empty trap stream.
 errors=[]
 if not provenance_ok: errors.append('unverified provenance')
 if not dut or not spike: errors.append('empty commit stream')
 if dut!=spike: errors.append('ordered GPR/FPR commit mismatch')
 traps_known=traps_dut is not None and traps_spike is not None
 if traps_known:
  if any(set(x)!={'pc','cause','tval'} for x in traps_dut+traps_spike): errors.append('incomplete trap record')
  elif traps_dut!=traps_spike: errors.append('trap mismatch')
 status='FAIL' if errors else ('PASS_SCOPED' if traps_known else 'INCONCLUSIVE')
 return dict(status=status,errors=errors,trap_scope='CHECKED' if traps_known else 'UNAVAILABLE',
  policy='Exact ordered bounded PC/raw/GPR/FPR commits and explicit trap records; no CSR/memory equivalence; missing trace/trap evidence fails closed.',
  architectural_equivalence='NOT_ESTABLISHED',hit_verification='NOT_VERIFIED',coverage_merge='NOT_RUN')
