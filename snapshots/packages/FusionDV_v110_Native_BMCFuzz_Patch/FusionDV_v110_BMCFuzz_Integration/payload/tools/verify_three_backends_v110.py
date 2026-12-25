#!/usr/bin/env python3
"""Single-command 3-way integration smoke. BMC native never launched here."""
from __future__ import annotations
import argparse,json,os,subprocess,sys,time,secrets
from datetime import datetime,timezone
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
GOALS={'DIV_OVERFLOW':'DATA','LW_ADD_ADJACENT_RAW':'SEQUENCE','RTL_TOGGLE_COVERAGE':'STATE'}

def execute(cmd,seconds,out,index):
    started=time.perf_counter()
    try:
        p=subprocess.run([sys.executable,str(ROOT/'fusiondv.py'),*cmd] if cmd[0]!='UNIT_TESTS' else [sys.executable,'-m','unittest','discover','-s','tests','-p','test_v110.py','-v'],
                         cwd=ROOT,capture_output=True,text=True,errors='replace',timeout=seconds)
        result={'name':cmd[0],'args':cmd[1:],'returncode':p.returncode,'seconds':round(time.perf_counter()-started,3),
                'stdout_tail':p.stdout[-1500:],'stderr_tail':p.stderr[-1000:]}
        markers=[line.partition('RESULT_JSON=')[2].strip() for line in p.stdout.splitlines() if line.startswith('RESULT_JSON=')]
        if len(markers)==1:
            path=Path(markers[0])
            try:
                if path.is_file() and path.resolve().is_relative_to(ROOT.resolve()):
                    summary=json.loads(path.read_text(encoding='utf-8'))
                    result['reported_status']=summary.get('status')
                    result['result_json']=str(path)
                    result['strategy']=summary.get('attempts',[{}])[0].get('plan',{}).get('strategy') if summary.get('attempts') else None
            except (ValueError,OSError,TypeError):pass
        (out/f'step_{index:02d}.stdout.log').write_text(p.stdout,encoding='utf-8')
        (out/f'step_{index:02d}.stderr.log').write_text(p.stderr,encoding='utf-8')
        return result
    except subprocess.TimeoutExpired as exc:
        return {'name':cmd[0],'returncode':124,'seconds':round(time.perf_counter()-started,3),
                'reported_status':'TIMEOUT','error':str(exc)}

def main(argv=None):
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--with-llm',action='store_true',help='Call Ollama Qwen for each goal (plan only)')
    ap.add_argument('--with-iss',action='store_true',help='Run original DRVFuzz and RISCV-DV via v1.0 (can take minutes)')
    a=ap.parse_args(argv)
    out=ROOT/'experiments'/'integration_v110'/(datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%SZ_')+secrets.token_hex(3))
    out.mkdir(parents=True,exist_ok=False)
    todo=[(['UNIT_TESTS'],30)]
    for goal in GOALS:todo.append((['agent-v11','--goal',goal,'--policy','registry','--plan-only'],30))
    todo.append((['bmc','doctor'],40)) # absence is expected until BMC RTL/NOOP is installed
    if a.with_llm:
        for goal in GOALS:todo.append((['agent-v11','--goal',goal,'--policy','llm','--plan-only'],130))
    if a.with_iss:
        for goal in ['DIV_OVERFLOW','LW_ADD_ADJACENT_RAW']:
            todo.append((['agent-v11','--goal',goal,'--policy','registry','--budget','1'],600))
    rows=[]
    for i,(cmd,timeout) in enumerate(todo,1):
        print(f'[{i}/{len(todo)}] {" ".join(cmd)}',flush=True)
        row=execute(cmd,timeout,out,i)
        # doctor NOT_CONFIGURED is a documented environment readiness blocker, not a unit test failure
        if cmd[0]=='bmc':
            row['expected_if_unconfigured']='returncode=2, status=NOT_CONFIGURED'
            try: row['reported_status']=json.loads(row.get('stdout_tail','')).get('status')
            except (ValueError,TypeError,AttributeError): pass
            row['passed'] = (row['returncode']==0 and row.get('reported_status')=='READY') or (row['returncode']==2 and row.get('reported_status')=='NOT_CONFIGURED')
        elif cmd[0]=='UNIT_TESTS':row['passed']=row['returncode']==0
        else:
            row['passed']=row['returncode']==0 and (row.get('reported_status') not in ('ERROR','ROUTE_REJECTED','TIMEOUT'))
            if cmd[0]=='agent-v11' and '--plan-only' in cmd:
                goal=cmd[cmd.index('--goal')+1]
                row['passed']=row['passed'] and row.get('strategy')==GOALS[goal]
        rows.append(row)
        label='READY' if cmd[0]=='bmc' and row.get('reported_status')=='READY' else ('ENV_NOT_CONFIGURED' if cmd[0]=='bmc' and row.get('reported_status')=='NOT_CONFIGURED' else ('PASS' if row['passed'] else 'FAIL'))
        print(f" -> {label} status={row.get('reported_status', 'see log')} seconds={row['seconds']}",flush=True)
    report={'schema':'fusiondv.v110.integration_smoke.1','unit_test_mock_scope':True,
            'with_llm':a.with_llm,'with_real_iss':a.with_iss,'with_native_bmcfuzz':False,
            'rtl_dut_coverage_measured':False,'steps':rows,
            'passed_steps':sum(r['passed'] for r in rows),'total_steps':len(rows),
            'warning':'This integration smoke never launches native BMCFuzz; doctor checks readiness only.'}
    p=out/'integration_report.json';p.write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
    print(f'INTEGRATION_REPORT={p}')
    return 0 if all(r['passed'] for r in rows) else 1
if __name__=='__main__':raise SystemExit(main())
