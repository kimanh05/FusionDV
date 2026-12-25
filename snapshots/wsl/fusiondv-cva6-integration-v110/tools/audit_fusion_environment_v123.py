from pathlib import Path
import subprocess,json,sys
R=Path('/home/kiman/fusiondv-cva6-integration-v110');sys.path.insert(0,str(R/'tools'))
import cva6_benchmark_v121 as b
commands={'uname':['uname','-a'],'cpu':['lscpu'],'memory':['free','-b'],'gcc':['riscv64-unknown-elf-gcc','--version'],'spike':['/home/kiman/riscv-tools/install/bin/spike','--help'],'verilator':['/home/kiman/riscv-tools/oss-cad-suite/bin/verilator','--version'],'ollama_models':['powershell.exe','-NoProfile','-NonInteractive','-Command',"[Console]::OutputEncoding=[System.Text.Encoding]::UTF8; (Invoke-RestMethod 'http://127.0.0.1:11434/api/tags').models | Select-Object name,digest,size | ConvertTo-Json -Depth 5"]}
result={}
for name,cmd in commands.items():
 try:
  x=subprocess.run(cmd,capture_output=True,text=True,encoding='utf-8',errors='replace',timeout=20);result[name]=dict(command=cmd,returncode=x.returncode,stdout=x.stdout[:12000],stderr=x.stderr[:3000])
 except Exception as e:result[name]=dict(error=str(e))
b.save(R/'experiments/benchmark_v121/environment_audit.json',result)
print(json.dumps({k:dict(returncode=v.get('returncode'),error=v.get('error')) for k,v in result.items()}))
