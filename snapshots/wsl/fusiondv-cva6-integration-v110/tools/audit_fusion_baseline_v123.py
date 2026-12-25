from pathlib import Path
import sys,json,subprocess,hashlib
R=Path('/home/kiman/fusiondv-cva6-integration-v110');sys.path.insert(0,str(R/'tools'))
import cva6_benchmark_v121 as b
C=b.p.DEFAULT_CVA6;br=b.orch.bridge_at(C);base=C/'logs/round1g/coverage_round1g_merged.dat';bins=br.read_covergroups(base)
out=R/'experiments/benchmark_v121';out.mkdir(exist_ok=True)
evidence={};parsed={}
for f in sorted((C/'logs/round1g').rglob('*')):
 if f.is_file() and f.suffix in ('.dat','.log','.yaml'):
  evidence[str(f)]=dict(sha256=b.p.sha(f),bytes=f.stat().st_size)
  if f.suffix=='.dat':
   try:
    x=br.read_covergroups(f)
    evidence[str(f)].update(total=len(x),hit=sum(v>0 for v in x.values()),same_universe=x.keys()==bins.keys())
    if x.keys()==bins.keys():parsed[str(f)]={k for k,v in x.items() if v>0}
   except Exception as ex:evidence[str(f)]['parse_error']=str(ex)
pin={}
for name,path in [('FusionDV',R),('CVA6',C),('RISCV-DV',Path('/home/kiman/riscv-tools/riscv-dv')),('Cascade',Path('/home/kiman/riscv-tools/cascade-meta')),('DRVFuzz',Path('/home/kiman/riscv-tools/DRVFuzz-cva6-rv64imafdc/DRVFuzz'))]:
 def git(*args):
  d=subprocess.run(['git','-C',str(path),*args],capture_output=True,text=True);return dict(returncode=d.returncode,stdout=d.stdout.strip(),stderr=d.stderr.strip())
 pin[name]=dict(path=str(path),HEAD=git('rev-parse','HEAD'),status=git('status','--porcelain','--untracked-files=no'))
source={}
for path in [C,Path('/home/kiman/riscv-tools/DRVFuzz-cva6-rv64imafdc/DRVFuzz')]:
 for f in path.rglob('*'):
  if f.is_file() and not f.is_symlink() and f.suffix in ('.sv','.v','.rs','.toml') and not any(x in f.parts for x in ('target','.git','logs','work-ver-cov')):source[str(f)]=b.p.sha(f)
basehit={k for k,v in bins.items() if v>0};py=str(C/'logs/round1g/coverage_pyflow_compressed.dat');old=[k for k in parsed if '/preexisting_' in k]
joins={k:dict(union_matches_baseline=(parsed[k]|parsed.get(py,set()))==basehit,preexisting_only_hits=len(parsed[k]-parsed.get(py,set())),pyflow_only_hits=len(parsed.get(py,set())-parsed[k])) for k in old}
result=dict(baseline_sha256=b.p.sha(base),baseline_hit=len(basehit),total=len(bins),evidence=evidence,source_revisions=pin,source_hashes=source,reconstruction=joins,E0='NOT_EXECUTED: historical merged baseline provenance does not establish riscv-dv-only generator arm')
b.save(out/'baseline_provenance_audit.json',result)
lines=['# Audit provenance baseline Round1G','','Đọc trực tiếp native .dat và log hiện có. Không tự gắn nhãn riscv-dv-only cho 506 bin.','',f'Baseline: {len(basehit)}/{len(bins)}, SHA256 `{b.p.sha(base)}`.','','|Native file|HIT|Total|','|---|---:|---:|']
for f,x in evidence.items():
 if 'hit' in x:lines.append(f'|`{Path(f).name}`|{x["hit"]}|{x["total"]}|')
lines+=['','Reconstruction (exact bin IDs):','```json',json.dumps(joins,indent=2),'```','','Log generate/compile có đường dẫn riscv-dv/run.py, testlist pyflow_branch_smoke.yaml và assembly được compile. Đây là bằng chứng có thành phần PyFlow; chưa chứng minh nguồn của mọi preexisting bin. E0 vẫn chưa được chạy; cần adapter PyFlow end-to-end độc lập và kiểm chứng artifact trước khi so sánh.','', 'Git HEAD/status và hash source RTL/Rust/TOML hiện tại nằm trong baseline_provenance_audit.json; repo không có git được ghi đúng lỗi, không tạo SHA giả.']
(out/'BASELINE_PROVENANCE_VI.md').write_text('\n'.join(lines));print('\n'.join(lines[:20]))
