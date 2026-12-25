"""Pause parent dispatch, drain current children, then stop parent for resume."""
import json,os,signal,time
from pathlib import Path
pid=292904;parent=Path('/proc')/str(pid);children=set()
if parent.exists():
    os.kill(pid,signal.SIGSTOP)
    for t in (parent/'task').iterdir():
        try:children.update(map(int,(t/'children').read_text().split()))
        except FileNotFoundError:pass
    print('Dispatch paused; draining existing children:',sorted(children),flush=True)
    def running(p):
        try:return (Path('/proc')/str(p)/'stat').read_text().split(')')[1].split()[0]!='Z'
        except FileNotFoundError:return False
    while any(running(p) for p in children):time.sleep(1)
    os.kill(pid,signal.SIGTERM);os.kill(pid,signal.SIGCONT)
    out=Path.home()/'fusiondv-cva6-integration-v110/reports/scope_continue_20261104/runner_switch.json'
    out.write_text(json.dumps({'stopped_parent':pid,'drained_children':sorted(children),'reason':'Resume using same scoped RTL archive with bounded ELF-segment SRAM harness; prior completed checkpoints retained; drained attempts without checkpoint superseded and evidence preserved.'},indent=2))
    print('Drained; safe to resume with two workers.',flush=True)
