import gzip, json, sys, collections
from pathlib import Path
sys.path.insert(0, "/home/kiman/fusiondv-r7-wip/fusiondv-cva6-integration-v110/tools")
import cva6_oracle as oracle
def text(d, name):
    p = d / name
    return p.read_text(errors="replace") if p.is_file() else gzip.open(str(p) + ".gz", "rt", errors="replace").read()
stats = collections.Counter()
for camp in sys.argv[1:]:
    camp = Path(camp)
    for att_path in sorted(camp.glob("round_*/attempt_*/attempt.json")):
        d = att_path.parent
        att = json.loads(att_path.read_text())
        if att.get("status") != "MEASURED": continue
        if not any(s.startswith(("FFLAGS:f", "FPR_RESULT:f")) for s in att.get("signatures", [])): continue
        ri = json.loads((d / "replay_inputs.json").read_text())
        tohost = int([a for a in ri["dut"] if a.startswith("+tohost_addr=")][0].split("=")[1], 16)
        cl = text(d, "cov_commit_hart_0.log")
        run = oracle.evaluate(text(d, "trace_rvfi_hart_00.dasm"), text(d, "spike.log"), cl, tohost)
        stream = [r for r in oracle.committed_stream(oracle.parse_commit_log(cl)) if r["kind"] == "R"]
        for cls in ("FFLAGS", "FPR_RESULT"):
            row = run["classes"][cls]
            if row["status"] != "FAIL": continue
            fm = row["first_mismatch"]; i = fm.get("index")
            if not isinstance(i, int) or i >= len(stream) or "pc" not in fm: continue
            r = stream[i]
            if int(fm["pc"], 16) != r["pc"]:
                stats[(cls, "MISALIGNED")] += 1; continue
            if not r["mn"].startswith(("I_FDIV", "I_FSQRT", "I_FCVT_W", "I_FCVT_L")): continue
            single = r["mn"].endswith("_S")
            unboxed = single and (r["opa"] >> 32) != 0xffffffff or (single and r["mn"].startswith("I_FDIV") and (r["opb"] >> 32) != 0xffffffff)
            extra = None
            if cls == "FFLAGS":
                extra = "dut=%d before=%d after=%d" % (fm.get("dut_op_flags"), fm.get("ref_before"), fm.get("ref_after"))
            stats[(cls, r["mn"], "rm=%d" % r["rm"], "unboxed" if unboxed else "boxed", extra if cls == "FFLAGS" else (hex(r["opa"]), hex(r["opb"]), json.dumps(fm["rtl"]), json.dumps(fm["ref"]), str(d)))] += 1
for k, v in sorted(stats.items(), key=lambda kv: -kv[1]): print(v, k)
