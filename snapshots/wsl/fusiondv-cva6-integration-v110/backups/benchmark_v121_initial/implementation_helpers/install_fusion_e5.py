from pathlib import Path
R=Path('/home/kiman/fusiondv-cva6-integration-v110')
s=(R/'tools/cva6_benchmark_v121.py').read_text()
s=s.replace("import cva6_qwen_compact_v116 as qwen", "import cva6_qwen_compact_v116 as qwen\nimport cva6_state_proxy_v120 as formal")
s=s.replace("def validate_plan(plan,round_name):",'''def bmc_gate(previous,union,baseline):
    if baseline.get(formal.TARGET,0)>0 or formal.TARGET in union:
        return 'SKIP_SUPPORTED_TARGET_ALREADY_HIT'
    if len(previous)<5 or not all(r.get('dut_completed') and r.get('unique_new')==0 for r in previous[-5:]):
        return 'SKIP_NOT_STAGNANT'
    if any(r.get('action')==g.STATE for r in previous[-5:]):
        return 'SKIP_FORMAL_ALREADY_ATTEMPTED_IN_WINDOW'
    return 'ELIGIBLE_BOUNDED_JALR_PROXY_ONLY'

def validate_plan(plan,round_name):
    if plan.get('benchmark_arm')=='E5' and plan.get('decision',{}).get('action_id')==g.STATE:
        if plan.get('benchmark_gate')!='ELIGIBLE_BOUNDED_JALR_PROXY_ONLY' or plan.get('resume_binding',{}).get('round')!=round_name:
            raise ValueError('E5 gate/binding mismatch')
        orch.runner.checked_plan(plan);formal.validate_plan(plan)
        root=Path(plan['benchmark_root']).resolve()
        manifest=root/'manifest.json'
        if str(manifest) not in plan['provenance']:raise ValueError('E5 missing campaign manifest pin')
        history=plan.get('benchmark_history',[])
        if len(history)<5 or len(set(history))!=len(history):raise ValueError('E5 insufficient unique history')
        rs=[];union=set()
        report=p.old.load_report(p.DEFAULT_CVA6/'logs/round1g/bridge/round1g_coverage.json')
        for i,name in enumerate(history):
            path=Path(name)
            expected=root/f'E5_trial{plan["benchmark_trial"]}'/f'test{i:05d}'/'measurement.json'
            if path!=expected or path.is_symlink() or str(path) not in plan['provenance']:raise ValueError('E5 history path/pin mismatch')
            row=load_history=json.loads(path.read_text())
            if row['arm']!='E5' or row['trial']!=plan['benchmark_trial'] or row['attempt']!=i+1:raise ValueError('E5 mixed arm/trial history')
            if row.get('dut_completed'):
                fb=feedback.verified_feedback(Path(row['dut_result']).parent,p.DEFAULT_CVA6,report)
                if fb['candidate_new_bins']!=row['new_bins']:raise ValueError('E5 history/native mismatch')
                if row['unique_new']!=len(set(fb['candidate_new_bins'])-union):raise ValueError('E5 falsified stagnation gain')
                union.update(fb['candidate_new_bins'])
            rs.append(row)
        baseline=orch.bridge_at(p.DEFAULT_CVA6).read_covergroups(p.DEFAULT_CVA6/'logs/round1g/coverage_round1g_merged.dat')
        if bmc_gate(rs,union,baseline)!='ELIGIBLE_BOUNDED_JALR_PROXY_ONLY':raise ValueError('E5 gate not supported by native history')
        return
''')
s=s.replace("    cmd,cwd,env=g.command(action,out,seed if action==g.SEQUENCE else None)","    if action==g.STATE:return g.generate(action,out,plan,round_name,timeout,execute=True)\n    cmd,cwd,env=g.command(action,out,seed if action==g.SEQUENCE else None)")
s=s.replace("choices=['E1','E2','E3','E4']", "choices=['E1','E2','E3','E4','E5']")
s=s.replace("if arm=='E4':", "if arm in ('E4','E5'):")
s=s.replace("                        row['action']=action", "                        if arm=='E5':\n                            row['bmc_gate']=bmc_gate(previous,union,baseline)\n                            if row['bmc_gate']=='ELIGIBLE_BOUNDED_JALR_PROXY_ONLY':action=g.STATE\n                        row['action']=action")
s=s.replace("                        plan['resume_binding']=dict(round=round_name)",'''                        if action==g.STATE:
                            _,plan=p.build(p.DEFAULT_CVA6/'logs/round1g/bridge/round1g_coverage.json')
                            plan['candidates'] += [g.candidate(report),formal.candidate(report)]
                            plan.update(generator_interface='v116',executable_generator_actions=[g.STATE],requested_goal='STATE',planner='CONDITIONAL_BMC_BENCHMARK',benchmark_arm='E5',benchmark_gate=row['bmc_gate'],state_binding=dict(profile=formal.ID,target=formal.TARGET,profile_sha256=formal.PROFILE_SHA,scope=formal.SCOPE))
                            plan['decision']=p.validate_choice(dict(action_id=g.STATE,reason='Stagnation and a supported uncovered JALR target in this isolated arm.',first_check='Generate one new ELF from a bounded formal JALR witness.'),plan['candidates'])
                            plan['provenance'].update(source)
                            plan.update(benchmark_root=str(root),benchmark_trial=trial,benchmark_history=[])
                            plan['provenance'][str(root/'manifest.json')]=p.sha(root/'manifest.json')
                            for r in previous:
                                mf=root/f'E5_trial{trial}'/f'test{r["attempt"]-1:05d}'/'measurement.json'
                                plan['provenance'][str(mf)]=p.sha(mf)
                                plan['benchmark_history'].append(str(mf))
                        plan['resume_binding']=dict(round=round_name)''')
s=s.replace('cva6_benchmark_worker_v121.py','cva6_benchmark_worker_v122.py')
s=s.replace("E5='DEFERRED_ISOLATED_FORMAL_ARM_NOT_VALIDATED'", "E5='CONDITIONAL_SEPARATE_ISOLATED_ARM_5_ZERO_GAIN_COMPLETED_TESTS_AND_UNCOVERED_SUPPORTED_JALR'")
s=s.replace('E5: DEFERRED — target JALR đã được quan sát trong lịch sử phát triển, chưa chắc trong baseline hoặc từng arm mới. Runner này chưa có arm formal biệt lập được kiểm chứng; không gọi BMC hoặc công bố E5. Không nhập HIT từ lịch sử phát triển.', 'E5: nhánh riêng, dùng Qwen DATA/SEQUENCE; chỉ gọi bounded JALR proxy khi 5 test hoàn tất liên tiếp không tăng bin và target duy nhất chưa HIT trong chính arm. Target đã HIT thì SKIP; không nhập lịch sử phát triển. Không phải BMC full-core.')
(R/'tools/cva6_benchmark_v122.py').write_text(s)
w=(R/'tools/cva6_benchmark_worker_v121.py').read_text().replace('import cva6_benchmark_v121 as bench','import cva6_benchmark_v122 as bench')
(R/'tools/cva6_benchmark_worker_v122.py').write_text(w)
