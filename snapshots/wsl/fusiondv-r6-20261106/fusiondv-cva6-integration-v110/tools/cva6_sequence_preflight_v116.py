"""Explicit generator-only audit smoke. Never qualifies as agent gain."""
import json,sys,time,uuid
from pathlib import Path
import cva6_generators_v116 as g
import cva6_coverage_plan_v114 as p

def main():
    out=p.ROOT/'experiments/cva6_closure/sequence_preflight_v116'/ (time.strftime('%Y%m%dT%H%M%SZ',time.gmtime())+'-'+uuid.uuid4().hex[:10])
    out.mkdir(parents=True,exist_ok=False)
    plan=out/'preflight_plan.json'
    p.write_new(plan,dict(planner='AUDIT_PREFLIGHT_NOT_AGENT',decision={'action_id':g.SEQUENCE},execution='GENERATOR_ONLY',agent_gain='NOT_MEASURED'))
    run=out/'generator';run.mkdir()
    try:
        r=g.generate(g.SEQUENCE,run,plan,'round1j',120,execute=True)
        r.update(status='GENERATOR_PREFLIGHT_PASS',agent_gain='NOT_MEASURED',dut_completion='NOT_RUN',architectural_equivalence='NOT_CHECKED',coverage_merge='NOT_RUN',output=str(out))
        p.write_new(out/'result.json',r); print(json.dumps(r));return 0
    except Exception as exc:
        p.write_new(out/'result.json',dict(status='GENERATOR_PREFLIGHT_FAILED',error=str(exc),dut_completion='NOT_RUN',coverage_merge='NOT_RUN'))
        print(json.dumps(dict(output=str(out),error=str(exc))));return 2
if __name__=='__main__':sys.exit(main())
