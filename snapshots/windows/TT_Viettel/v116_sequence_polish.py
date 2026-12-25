from pathlib import Path
import shutil
R=Path('/home/kiman/fusiondv-cva6-integration-v110');T=R/'tools';B=sorted((R/'backups').glob('sequence-v116-*'))[-1]
def edit(name,old,new):
 p=T/name;s=p.read_text()
 if old not in s:raise ValueError((name,old[:50]))
 if not (B/name).exists():shutil.copy2(p,B/name)
 p.write_text(s.replace(old,new))
edit('cva6_dut_adapter_v116.py',"                # One generator manifest may start the DUT at most once.\n                with (runner/'.dut_consumed').open('x') as consumed: consumed.write(str(out)+'\\n')\n",'')
edit('cva6_dut_adapter_v116.py',"                saved = out / 'preexisting_shared_coverage.dat'","                # Reserve before touching shared state; failed/replayed rounds cannot consume it.\n                with (runner/'.dut_consumed').open('x') as consumed: consumed.write(str(out)+'\\n')\n                saved = out / 'preexisting_shared_coverage.dat'")
edit('cva6_generators_v116.py','def command(action,directory):','def command(action,directory,seed=None):')
edit('cva6_generators_v116.py',"    env=os.environ.copy()\n    env.update", "    seed=value['seed'] if seed is None else seed\n    if not isinstance(seed,int) or not 1<=seed<=2147483647: raise ValueError('invalid PyFlow seed')\n    env=os.environ.copy()\n    env.update")
edit('cva6_generators_v116.py',"'--seed',str(value['seed'])","'--seed',str(seed)")
edit('cva6_generators_v116.py',"    cmd,cwd,env=command(action,directory)","    seed=None\n    if action==SEQUENCE:\n        import hashlib\n        record=json.loads(plan.read_text())\n        seed=12571 if record.get('planner')=='AUDIT_PREFLIGHT_NOT_AGENT' else 1+int(hashlib.sha256((str(directory.resolve())+p.sha(plan)+round_name).encode()).hexdigest()[:8],16)%2147483647\n    cmd,cwd,env=command(action,directory,seed)")
edit('cva6_generators_v116.py',"dut_completion='NOT_RUN',coverage_merge='NOT_RUN',agent_gain='NOT_MEASURED')","dut_completion='NOT_RUN',coverage_merge='NOT_RUN',agent_gain='NOT_MEASURED',seed=seed)")
edit('cva6_generators_v116.py',"backend='RISCV-DV PyFlow',seed=12571","backend='RISCV-DV PyFlow',seed=seed")
# Keep the smoke seed pinned, while actual rounds record a fresh bounded seed.
edit('cva6_generators_v116.py',"Pinned local PyFlow, 300 instructions, seed 12571, gen/gcc_compile only;", "Pinned local PyFlow, 300 instructions, audited smoke seed 12571 and per-run bounded seeds, gen/gcc_compile only;")
edit('cva6_orchestrator_v116.py',"    for action in generators.PROFILES:\n        generators.preflight(action)\n    plan['verified_previous_round_feedback']", "    plan['executable_generator_actions']=[]\n    plan['generator_capabilities']={}\n    for action in generators.PROFILES:\n        try:\n            generators.preflight(action)\n            plan['executable_generator_actions'].append(action)\n            plan['generator_capabilities'][action]='EXECUTABLE_GENERATOR'\n        except Exception as exc:\n            plan['generator_capabilities'][action]='UNAVAILABLE: '+str(exc)\n    plan['verified_previous_round_feedback']")
edit('cva6_execution_runner_v114.py',"    if plan.get('candidates')!=candidates:","    if plan.get('generator_interface')=='v116':\n        if chosen['id'] not in plan.get('executable_generator_actions',[]): raise ValueError('action unavailable in planning snapshot')\n        generators.preflight(chosen['id'])\n    if plan.get('candidates')!=candidates:")
edit('cva6_qwen_compact_v116.py',"    if not allowed:\n", "    allowed=[c for c in allowed if c['id'] in plan.get('executable_generator_actions',[x['id'] for x in allowed])]\n    if not allowed:\n")
edit('cva6_qwen_compact_v116.py',"        capabilities='DATA DRVFuzz", "        executable_backend_status=plan.get('generator_capabilities',{}),\n        capabilities='DATA DRVFuzz")
# General lesson must apply to either backend; preserve original feedback files.
edit('cva6_feedback_plan_v115.py',"lesson='M instructions and MUL generation did not establish max_signed operands. Do not repeat opcode-presence inspection as a new experiment. No verified exact-operand generator interface yet.',", "lesson=('Sequence generation completed; candidate hits are unmerged and architectural correctness remains unproven.' if r.get('generator_action')=='EXPLORE_SEQUENCE_PYFLOW' else 'M instructions and MUL generation did not establish max_signed operands. Do not repeat opcode-presence inspection as a new experiment. No verified exact-operand generator interface yet.'),")
print('final safeguards applied')
