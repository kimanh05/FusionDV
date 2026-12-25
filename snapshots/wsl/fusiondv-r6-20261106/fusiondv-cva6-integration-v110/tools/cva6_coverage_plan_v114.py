#!/usr/bin/env python3
"""Evidence-grounded CVA6 planner v1.14; always PLAN_ONLY."""
from __future__ import annotations
import argparse, csv, hashlib, json, re, shutil, subprocess, sys
from pathlib import Path
from datetime import datetime, timezone
import cva6_coverage_plan_v113 as old
ROOT=old.ROOT
from fusiondv_release_paths import CVA6 as DEFAULT_CVA6
MAX='cg_m_ext.cp_operand_corner.max_signed'

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def write_new(p, data):
    p=Path(p); p.parent.mkdir(parents=True,exist_ok=True)
    with p.open('x',encoding='utf-8') as f:
        json.dump(data,f,indent=2,ensure_ascii=False); f.write('\n')

def evidence(cva6):
    rtl=cva6/'src/cov/m_ext_cov.sv'; pkg=cva6/'src/cov/cva6_cov_pkg.sv'
    s=rtl.read_text(); t=pkg.read_text()
    checks=[r'cp_operand_corner\s*:\s*coverpoint ocls iff \(ocls_v\)',r'cg_m_ext_i.sample\(r.mn, int_cls\(r.opa\), is_mul, divz, ovf\)',r'cg_m_ext_i.sample\(r.mn, int_cls\(r.opb\), is_mul, divz, ovf\)',r'if \(r.valid && r.ops_vld && \(is_mul \|\| is_div\)\)',r'is_mul = r.mn inside \{I_MUL, I_MULH, I_MULHSU, I_MULHU, I_MULW\}']
    if not all(re.search(x,s) for x in checks) or not re.search(r"if \(v == 64'h7FFF_FFFF_FFFF_FFFF\)\s+return IC_MAX_S",t):
        raise ValueError('RTL predicate changed: manual evidence review required')
    return {str(p.resolve()):sha(p) for p in (rtl,pkg)}

def make_candidates(report):
    holes={b.id for b in report.bins if b.enabled and b.hits==0}
    result=[]
    if MAX in holes:
        base={'missing_bin_count':1,'example_bin_ids':[MAX], 'exact_bin_to_cov':{MAX:'COV-013'},'mapping_status':'VERIFIED_LOCAL_RTL_AND_MATRIX',
              'sampling_predicate':"rst_n && ret[i].valid && ret[i].ops_vld && mnemonic in {MUL,MULH,MULHU,MULHSU,MULW} && (opa == 0x7fffffffffffffff || opb == 0x7fffffffffffffff); int_cls uses full 64 bits even for MULW",
              'strategy':'DATA','execution_ready':False}
        result.append(dict(base,id='DATA_M_MUL_MAX_SIGNED',target='Exact multiply max_signed condition',backend='DIRECTED_DIAGNOSTIC_ONLY',capability='DIRECTED_DIAGNOSTIC_ONLY',profile=None,
            preflight='Diagnostic MUL t0=0x7fffffffffffffff,t1=1 reached bin; not an Agent gain. No verified DRVFuzz exact-operand interface. Autonomous execution unsupported.'))
        result.append(dict(base,id='EXPLORE_M_GENERATOR',target='Bounded random CVA6 generation; exact operand hit NOT guaranteed',backend='DRVFuzz CVA6 RV64',capability='GENERATOR_CAPABLE_UNCONSTRAINED',profile='DRVFUZZ_CVA6_RV64_PROVEN',
            preflight='Generate one ELF using pinned proven profile; inspect assembly. Generator can emit M opcodes but exact max_signed operands are NOT guaranteed; no coverage reward until measured DUT feedback.'))
    # Other condition-oriented actions remain unsupported until their sampler and generator are verified.
    for c in old.make_candidates(report)[0]:
        if c['id']=='DATA_M_DIVISION_CORNERS':
            bins=[x for x in c['example_bin_ids'] if '.cross_div_opcode_divisor_zero.' in x]
            if not bins: continue
            c.update(id='DATA_M_DIVISOR_CONDITIONS',example_bin_ids=bins,missing_bin_count=len(bins),exact_bin_to_cov={x:'COV-014' for x in bins},mapping_status='VERIFIED_LOCAL_RTL_AND_MATRIX',sampling_predicate='rst_n && valid && ops_vld && matching divide/rem mnemonic; divisor_zero uses opb[31:0]==0 for W forms, opb==0 otherwise',preflight='Exact opcode/operand generation not verified; directed path unsupported.')
        else:
            c.update(exact_bin_to_cov={x:None for x in c['example_bin_ids']},mapping_status='NOT_VERIFIED',sampling_predicate='NOT_VERIFIED: inspect corresponding RTL sampler and matrix before execution')
        c.update(capability='EXPERIMENTAL_UNSUPPORTED',profile=None,execution_ready=False)
        result.append(c)
    return result

def compact(memory):
    if not memory:return None
    return {'latest_cumulative':memory['latest_cumulative'],'history_counts':{k:len(memory.get(k,[])) for k in ('coverage_timeline','planner_decision_history','measured_backend_outcomes')},
            'recent_measured_outcomes':[{k:x.get(k) for k in ('round','selected','execution','coverage_gain','target_hits','architectural_equivalence')} for x in memory.get('measured_backend_outcomes',[])[-2:]],
            'backend_capabilities':memory.get('backend_capabilities'), 'note':'Full memory preserved in source; historical missing targets are not current holes.'}

def rows(matrix,candidates):
    ids={v for c in candidates for v in c['exact_bin_to_cov'].values() if v}
    with matrix.open(encoding='utf-8-sig',newline='') as f: allrows=list(csv.DictReader(f,delimiter='\t'))
    if len({r['Cov ID'] for r in allrows})!=89: raise ValueError('Expected 89 distinct matrix COV IDs')
    selected=[{k:r[k] for k in ('Cov ID','Feature','Covergroup Name','Coverpoint / Cross','Sampling Point (trigger)')} for r in allrows if r['Cov ID'] in ids]
    for c in candidates:
        for bid,cov in c['exact_bin_to_cov'].items():
            if cov and not any(r['Cov ID']==cov and bid.split('.')[1] in r['Coverpoint / Cross'] for r in selected):
                raise ValueError('Exact mapping not supported by matrix: '+bid)
    return selected

def validate_choice(raw,candidates):
    if not isinstance(raw,dict) or set(raw)!={'action_id','reason','first_check'}:raise ValueError('Qwen response schema rejected')
    chosen=next((c for c in candidates if c['id']==raw['action_id']),None)
    if chosen is None:raise ValueError('Action outside allowlist')
    for k in ('reason','first_check'):
        if not isinstance(raw[k],str) or not raw[k].strip() or len(raw[k])>500:raise ValueError('Invalid response text')
    text=(raw['reason']+' '+raw['first_check']).lower()
    # Remove explicit negations before detecting positive success claims.
    # A bounded denial of a guarantee is not a positive feasibility claim.
    # Remove only the denied guarantee token, retaining later positive claims.
    text_claims=re.sub(r'\bwithout\s+(?:any\s+)?guarantee(?:s|d)?\b', '', text)
    claims=re.sub(r'\b(?:not|never|no|cannot|can not|does not|do not)\b[^.;\n]{0,120}', '', text_claims)
    if any(x in text for x in ('divw','divisor','divide')) and chosen['id'] in ('DATA_M_MUL_MAX_SIGNED','EXPLORE_M_GENERATOR'):
        raise ValueError('Stale divide justification for multiply target rejected')
    if re.search(r'(equivalence.{0,20}(passed|proven)|closure.{0,15}(achieved|complete)|\bguarantee(?:s|d)?\b.{0,60}(operand|hit|max_signed))',claims):raise ValueError('Unsupported success/feasibility claim')
    return dict(raw,execution_ready=False)

def build(report_path,experience=None,feedback=None,cva6=DEFAULT_CVA6,matrix=None):
    report=old.load_report(report_path)
    if report.origin!='rtl' or report.aggregation!='cumulative':raise ValueError('RTL cumulative report required')
    memory=old.validated_experience(experience,report) if experience else None
    fb=old.validated_feedback(feedback,report) if feedback else None
    candidates=make_candidates(report)
    matrix=matrix or ROOT/'experiments/cva6_closure/coverage_matrix_89.tsv'
    proofs=evidence(cva6)
    sources=[Path(report_path),Path(matrix),Path(__file__),Path(old.__file__)]
    sources += [Path(x) for x in (experience,feedback) if x]
    proofs.update({str(p.resolve()):sha(p) for p in sources})
    return report,{'schema':'fusiondv.coverage_plan.v1.14','created_at_utc':datetime.now(timezone.utc).isoformat(),'source_report':str(Path(report_path).resolve()),'model_id':report.model_id,
        'coverage':{'covered':report.covered,'total':report.total},'candidates':candidates,'relevant_matrix_rows':rows(Path(matrix),candidates),
        'compact_experience':compact(memory),'verified_previous_round_feedback':fb,'provenance':proofs,
        'execution':'NOT_RUN','mode':'PLAN_ONLY','architectural_equivalence':'NOT_CHECKED','closure_claim':'NOT_ESTABLISHED',
        'diagnostic_policy':'ISOLATED_NOT_AGENT_GAIN_NO_MERGE','issue_policy':'REPORT_ONLY_NO_AUTOMATIC_COVERAGE_EXCLUSION','cov_bin_mapping_otherwise':'NOT_VERIFIED','decision':None}

def windows_ollama_choose(report, candidates, model: str, timeout: int, feedback=None, experience=None):
    if not shutil.which("powershell.exe"):
        raise RuntimeError("powershell.exe not found: this mode expects Ollama running on Windows")
    system = (
        "You are the coverage-aware planner for FusionDV on CVA6. Select ONE id from "
        "the candidates supplied. These are tentative EXPERIMENT PREFLIGHTS, not verified "
        "test generators. Do not claim any coverage bin HIT, closure, or backend execution. "
        "Use target evidence, feasibility, and prior verified feedback if provided; "
        "prior coverage improvement is NOT proof of causal superiority over random selection. "
        "Experience is external memory, NOT model weight training. Do not count PLAN_ONLY "
        "decisions as measured rewards. Avoid repeating already completed preflight checks. "
        "Prefer a specific NEW discriminating experiment, accounting for diminishing returns "
        "and support constraints; explore alternative strategies when warranted. "
        "Do not claim prior architectural equivalence passed unless explicitly proven. "
        "Return only JSON with: action_id (exact candidate id), reason (brief), "
        "first_check (brief)."
    )
    context = {
        "dut": report.dut,
        "dut_config": report.dut_config,
        "model_id": report.model_id,
        "rtl_coverage": {"covered": report.covered, "total": report.total},
        "candidates": candidates,
        "verified_previous_round_feedback": feedback,
        "verified_multi_round_experience": experience,
        "notes": (
            "Unsigned DIVU/DIVUW/REMU/REMUW signed-overflow cross bins are excluded "
            "from action candidates pending ignore_bins/build consistency audit. "
            "Native BMCFuzz formal backend is not configured."
        ),
    }
    payload = {
        "model": model, "stream": False, "format": "json",
        "options": {"temperature": 0, "num_ctx": 8192, "num_predict": 250},
        "messages": [
            {"role": "system", "content": system},
            {"role": "user", "content": json.dumps(context, ensure_ascii=False)},
        ],
    }
    # Keep request data in Windows-accessible files, never in process argv.
    import tempfile

    temp_result = subprocess.run(
        ["powershell.exe", "-NoProfile", "-NonInteractive", "-Command",
         "[Console]::OutputEncoding=[System.Text.Encoding]::UTF8; [Console]::Write($env:TEMP)"],
        text=True, encoding="utf-8", capture_output=True, timeout=20, check=True,
    )
    windows_temp = temp_result.stdout.strip().lstrip("\ufeff")
    if not windows_temp:
        raise RuntimeError("Windows TEMP is empty")
    linux_temp = subprocess.run(
        ["wslpath", "-u", windows_temp], text=True, encoding="utf-8",
        capture_output=True, timeout=20, check=True,
    ).stdout.strip()
    bridge_dir = Path(tempfile.mkdtemp(prefix="fusiondv-ollama-", dir=linux_temp))
    try:
        request_path = bridge_dir / "request.json"
        script_path = bridge_dir / "bridge.ps1"
        request_path.write_text(json.dumps(payload, ensure_ascii=False), encoding="utf-8")
        ps = (
            "$ErrorActionPreference='Stop'\n"
            "[Console]::OutputEncoding=New-Object System.Text.UTF8Encoding($false)\n"
            "try {\n"
            " $body=[System.IO.File]::ReadAllBytes((Join-Path $PSScriptRoot 'request.json'))\n"
            f" $r=Invoke-RestMethod -Uri 'http://127.0.0.1:11434/api/chat' -Method POST -ContentType 'application/json; charset=utf-8' -Body $body -TimeoutSec {timeout}\n"
            " [Console]::Write($r.message.content)\n"
            "} catch {\n"
            " [Console]::Error.WriteLine($_.Exception.Message); [Console]::Error.WriteLine($_.ErrorDetails.Message)\n"
            " if ($_.Exception.Response) {\n"
            "  try { $reader=New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream()); [Console]::Error.WriteLine($reader.ReadToEnd()); $reader.Dispose() } catch {}\n"
            " }\n"
            " exit 1\n"
            "}\n"
        )
        script_path.write_text(ps, encoding="utf-8-sig")
        windows_script = subprocess.run(
            ["wslpath", "-w", str(script_path)], text=True, encoding="utf-8",
            capture_output=True, timeout=20, check=True,
        ).stdout.strip()
        done = subprocess.run(
            ["powershell.exe", "-NoProfile", "-NonInteractive", "-ExecutionPolicy",
             "Bypass", "-File", windows_script],
            text=True, encoding="utf-8", capture_output=True, timeout=timeout + 20,
        )
    finally:
        shutil.rmtree(bridge_dir)
    if done.returncode != 0:
        raise RuntimeError(f"Windows Ollama call failed (rc={done.returncode}): {done.stderr.strip()[:600]}")
    try:
        raw = json.loads(done.stdout.strip())
    except json.JSONDecodeError as ex:
        raise RuntimeError(f"Qwen response is not valid JSON: {done.stdout[:400]!r}") from ex
    return raw


def main():
    p=argparse.ArgumentParser(description=__doc__)
    for name in ('report','out'):p.add_argument('--'+name,type=Path,required=True)
    for name in ('experience','feedback','mock-response'):p.add_argument('--'+name,type=Path)
    p.add_argument('--cva6',type=Path,default=DEFAULT_CVA6);p.add_argument('--llm',action='store_true');p.add_argument('--model',default='qwen3:4b-instruct');p.add_argument('--llm-timeout',type=int,default=300)
    a=p.parse_args()
    if a.out.exists():p.error('Output already exists')
    if not 1<=a.llm_timeout<=300 or (a.llm and a.mock_response):p.error('Invalid timeout or selection mode')
    report,plan=build(a.report,a.experience,a.feedback,a.cva6)
    if not plan['candidates']:raise ValueError('No candidates')
    context={'experience':plan['compact_experience'],'relevant_matrix_rows':plan['relevant_matrix_rows'],'strict_rules':'Multiply target is COV-013; DIVW already hit if absent from candidates. Do not invent operand constraints. Return action_id,reason,first_check. PLAN_ONLY, equivalence NOT_CHECKED.'}
    if a.llm:
        raw=windows_ollama_choose(report,plan['candidates'],a.model,a.llm_timeout,None,context)
        write_new(a.out.with_suffix('.llm-response.json'),{'model':a.model,'response':raw,'mode':'UNVALIDATED_LLM_RESPONSE_NOT_EXECUTABLE'})
        plan['decision']=validate_choice(raw,plan['candidates']);plan['planner']='WINDOWS_OLLAMA_QWEN'
    elif a.mock_response:
        plan['decision']=validate_choice(json.loads(a.mock_response.read_text()),plan['candidates']);plan['planner']='MOCK_NOT_MEASURED'
    else:plan['planner']='CANDIDATES_ONLY'
    write_new(a.out,plan)
    print(json.dumps({'output':str(a.out),'coverage':plan['coverage'],'planner':plan['planner'],'decision':plan['decision'],'execution':'NOT_RUN'},ensure_ascii=False))
if __name__=='__main__':
    try:main()
    except (ValueError,OSError,RuntimeError,subprocess.SubprocessError) as e:print('PLANNING_FAILED:',e,file=sys.stderr);sys.exit(1)
