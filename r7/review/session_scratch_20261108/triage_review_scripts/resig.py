import gzip, json, sys, tempfile, shutil
from pathlib import Path
sys.path.insert(0, "/home/kiman/fusiondv-r7-wip/fusiondv-cva6-integration-v110/tools")
import cva6_oracle as oracle
import fusiondv_orchestrate as fo

def text(d, name):
    p = d / name
    if p.is_file():
        return p.read_text(errors="replace")
    return gzip.open(str(p) + ".gz", "rt", errors="replace").read()

camp = Path(sys.argv[1])
tmp = Path(tempfile.mkdtemp(dir=sys.argv[2]))
first = {}
for att_path in sorted(camp.glob("round_*/attempt_*/attempt.json")):
    d = att_path.parent
    att = json.loads(att_path.read_text())
    if att.get("status") != "MEASURED":
        continue
    ri = json.loads((d / "replay_inputs.json").read_text())
    tohost = int([a for a in ri["dut"] if a.startswith("+tohost_addr=")][0].split("=")[1], 16)
    spk = text(d, "spike.log")
    (tmp / "spike.log").write_text(spk)
    run = oracle.evaluate(text(d, "trace_rvfi_hart_00.dasm"), spk, text(d, "cov_commit_hart_0.log"), tohost)
    result = dict(dut_completed=True, spike_status="EXITED", spike_returncode=0, oracle=run["classes"],
                  deviation=dict(deviation_ids=att.get("deviation_ids") or []))
    sigs = fo.signatures(tmp, att["backend"], result, None)
    for s in sigs:
        first.setdefault(s["sig"], []).append((att["index"], s["category"], s.get("ki")))
shutil.rmtree(tmp)
for sig, rows in sorted(first.items()):
    cats = sorted(set(c for _, c, _ in rows))
    if len(cats) > 1:
        print(sig, "first:", rows[0], "categories over attempts:", {c: sum(1 for r in rows if r[1]==c) for c in cats})
