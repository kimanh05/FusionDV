from pathlib import Path
import ast
import subprocess
p=Path.home()/'fusiondv-cva6-integration-v110/tools/cva6_coverage_plan_v113.py'
b=p.with_name(p.name+'.bak-20261023-083037')
trees=[ast.parse(x.read_text()) for x in (b,p)]
for t in trees:
    t.body=[n for n in t.body if not isinstance(n,ast.FunctionDef) or n.name!='windows_ollama_choose']
assert ast.dump(trees[0])==ast.dump(trees[1])
print('ONLY_REQUESTED_FUNCTION_CHANGED=PASS')
r=subprocess.run(['powershell.exe','-NoProfile','-NonInteractive','-Command','[Console]::Write($env:TEMP)'],capture_output=True,text=True,check=True)
t=subprocess.run(['wslpath','-u',r.stdout.strip()],capture_output=True,text=True,check=True)
print('BRIDGE_TEMP_FILES_REMAINING:',len(list(Path(t.stdout.strip()).glob('fusiondv-ollama-*'))))
print('SOURCE_LINES:', next(i for i,l in enumerate(p.read_text().splitlines(),1) if l.startswith('def windows_ollama_choose')))
