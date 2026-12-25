import gzip, json, sys
from pathlib import Path
sys.path.insert(0, "/home/kiman/fusiondv-r7-wip/fusiondv-cva6-integration-v110/tools")
import cva6_oracle as oracle

def text(d, name):
    p = d / name
    if p.is_file():
        return p.read_text(errors="replace")
    return gzip.open(str(p) + ".gz", "rt", errors="replace").read()

d = Path(sys.argv[1])
att = json.loads((d / "attempt.json").read_text())
gen = d / "generator"
tohost = None
ri = json.loads((d / "replay_inputs.json").read_text())
tohost = int([a for a in ri["dut"] if a.startswith("+tohost_addr=")][0].split("=")[1], 16)
rtl, spk, cl = text(d, "trace_rvfi_hart_00.dasm"), text(d, "spike.log"), text(d, "cov_commit_hart_0.log")
run = oracle.evaluate(rtl, spk, cl, tohost)
print("signatures:", att.get("signatures"))
print("deviation_ids:", att.get("deviation_ids"), "gate", att.get("gate"), att.get("blockers"))
stream = [r for r in oracle.committed_stream(oracle.parse_commit_log(cl)) if r["kind"] == "R"]
for cls, row in run["classes"].items():
    if row["status"] == oracle.FAIL:
        fm = row["first_mismatch"]
        print(cls, row["mismatches"], json.dumps(fm))
        idx = fm.get("index")
        if isinstance(idx, int) and idx < len(stream):
            r = stream[idx]
            print("   commitlog R:", r["mn"], "pc", hex(r["pc"]), "rm", r["rm"], "opa", hex(r["opa"]), "opb", hex(r["opb"]), "fflags", r["fflags"], "result", hex(r["result"]))
