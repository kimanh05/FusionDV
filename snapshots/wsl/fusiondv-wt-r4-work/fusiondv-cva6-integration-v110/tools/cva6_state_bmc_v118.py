"""CVA6 unit STATE feasibility adapter. Deliberately unavailable to live agent."""
import argparse, hashlib, json, os, subprocess, time, uuid
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
PROFILE=ROOT/'configs/cva6_state_bmc_v118.json'
ACTION='EXPLORE_STATE_BMC'
def sha(path): return hashlib.sha256(Path(path).read_bytes()).hexdigest()
def preflight(profile=None):
    cfg=json.loads(PROFILE.read_text()) if profile is None else profile
    for name,digest in cfg['pins'].items():
        path=Path(name)
        if path.is_symlink() or not path.is_file() or sha(path)!=digest:
            raise ValueError('STATE input pin mismatch: '+name)
    return dict(action=ACTION, execution_ready=False, status='STATE_UNAVAILABLE',
        formal_unit_ready=True, witness_to_dut='NOT_PROVEN',
        reason='Unit FINISH witness is not full-core state replay; no functional-bin mapping or verified agent handoff.',
        dut_completion='NOT_RUN', coverage_merge='NOT_RUN', candidate_bins=[])
def run(cmd,cwd,name,timeout=90):
    with (cwd/name).open('x') as log:
        p=subprocess.run(cmd,cwd=cwd,stdout=log,stderr=subprocess.STDOUT,timeout=timeout,check=False)
    if p.returncode: raise RuntimeError(name+' failed rc='+str(p.returncode))
def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--formal',action='store_true')
    a=ap.parse_args()
    result=preflight()
    if not a.formal:
        print(json.dumps(result,indent=2)); return 2
    cfg=json.loads(PROFILE.read_text())
    out=ROOT/'experiments/cva6_closure/state_bmc_v118'/ (time.strftime('%Y%m%dT%H%M%SZ',time.gmtime())+'-'+uuid.uuid4().hex[:8])
    out.mkdir(parents=True,exist_ok=False)
    result.update(output=str(out),formal_status='ERROR',architectural_equivalence='NOT_CHECKED',profile_sha256=sha(PROFILE),pins=cfg['pins'])
    tool=Path(cfg['tool_bin'])
    envpath=str(tool)+os.pathsep+os.environ.get('PATH','')
    os.environ['PATH']=envpath
    try:
        # Slang reads the unchanged pinned serdiv and lzc implementations.
        sources=[cfg['harness'],cfg['math_pkg'],cfg['lzc'],cfg['serdiv']]
        script='read_slang -D FORMAL --top cva6_serdiv_formal '+' '.join(sources)+'; prep -top cva6_serdiv_formal -flatten; async2sync; dffunmap; write_smt2 -wires model.smt2'
        (out/'build.ys').write_text(script+'\n')
        run([str(tool/'yosys'),'-m','slang','-s','build.ys'],out,'elaborate.log')
        run([str(tool/'yosys-smtbmc'),'-s','z3','-c','-t','20','--dump-vcd','witness.vcd','--dump-yw','witness.yw','model.smt2'],out,'cover.log')
        log=(out/'cover.log').read_text()
        if 'Status: PASSED' not in log or not (out/'witness.vcd').is_file():
            raise ValueError('cover witness not proven')
        preflight() # source/tool drift rejection
        result.update(formal_status='UNIT_COVER_REACHED',formal_goal='serdiv DIVIDE -> FINISH, unsigned nonzero quotient',bounded_steps=20)
    except Exception as e: result['error']=str(e)
    result['artifacts']={str(p):sha(p) for p in out.iterdir() if p.is_file()}
    (out/'result.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))
    return 0 if result['formal_status']=='UNIT_COVER_REACHED' else 1
if __name__=='__main__': raise SystemExit(main())
