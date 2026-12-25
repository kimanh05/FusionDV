import pathlib as P,json,hashlib,shutil,subprocess as S,importlib.util,csv
root=P.Path.home()/'fusiondv-cva6-integration-v110';out=root/P.Path('/tmp/e1_evidence_current').read_text().strip();local=P.Path(__file__).parent/'e1_delivery_20261030'
agent=root/'experiments/cva6_closure/orchestrator_v116/20261030T061149Z-f1f8be96da';ar=json.loads((agent/'result.json').read_text());dut=P.Path(ar['dut_result']).parent
if not (out/'agent_dut_snapshot').exists():shutil.copytree(dut,out/'agent_dut_snapshot')
for n in ['daily_status.md','mentor_weekend.md','fusiondv_audit.md']:
 p=out/n;p.write_text(p.read_text()+'\n\nAgent final: ROUND_COMPLETED; next plan VALIDATED_ADVISORY_ONLY (chưa execute). Target cg_m_ext.cp_operand_corner.max_signed = MISS. Có 1 event DEV_074_EBREAK_TVAL: EBREAK pc=0x80000522, xtval=0x9002, collector expected PC. REVIEW_REQUIRED; chưa phân loại dứt điểm spec/config/RTL/checker, không merge hay tuyên bố functional pass.\n')
# Preserve comparator selection rationale.
p=out/'trace_diff_report.md';p.write_text(p.read_text()+'\nĐã đọc riscv-dv/scripts/spike_log_to_trace_csv.py và instr_trace_compare.py. Parser có dừng tại ECALL; comparator mặc định bỏ lệnh không cập nhật GPR. Để giữ toàn bộ PC/opcode/privilege và trap-handler execution trong SV39, dùng parser strict nhỏ trong replay_trace.py, thay vì gọi công cụ mặc định rồi suy diễn instruction equivalence.\n')
spec=importlib.util.spec_from_file_location('bridge',P.Path.home()/'riscv-tools/cva6-pulp-v1.0.0/tests/round1e/cva6_verilator_bridge.py');mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
native=mod.read_covergroups(dut/'coverage_isolated.dat');merged=list(csv.DictReader((root/'experiments/e1_python_directed/E1_CUMULATIVE_OBSERVED/merged_bins.tsv').open(),delimiter='\t'))
assert set(native)=={r['bin'] for r in merged}
novel=[r['bin'] for r in merged if r['merged_hit']=='0' and native[r['bin']]>0]
(out/'agent_observed_vs_e1.json').write_text(json.dumps(dict(isolated_hit=sum(v>0 for v in native.values()),new_observed_vs_E1=len(novel),bins=novel,promotion='NOT_ELIGIBLE_DEVIATION_REVIEW_REQUIRED',merge='NOT_RUN'),indent=2))
man=json.loads((out/'manifest.json').read_text());man['agent']['result']=ar;man['agent']['new_observed_vs_E1']=len(novel);man['agent']['deviation_review']='REVIEW_REQUIRED';man['agent']['dut_snapshot']='agent_dut_snapshot';(out/'manifest.json').write_text(json.dumps(man,indent=2))
for src in ['finalize_delivery.py','package_delivery.py']:shutil.copy2(P.Path(__file__).parent/src,out/src)
# Integrity of delivered evidence, excluding the manifest itself.
files=[p for p in sorted(out.rglob('*')) if p.is_file() and p.name!='evidence_files.sha256']
with (out/'evidence_files.sha256').open('w') as f:
 for p in files:f.write(hashlib.sha256(p.read_bytes()).hexdigest()+'  '+str(p.relative_to(out))+'\n')
check=S.run(['sha256sum','-c','evidence_files.sha256'],cwd=out,stdout=S.DEVNULL);assert check.returncode==0
# Mirror readable reports and small JSONs for clickable Windows workspace links.
local.mkdir(exist_ok=True)
for p in out.iterdir():
 if p.is_file() and (p.suffix=='.md' or p.name in ['manifest.json','trace_results.json','agent_observed_vs_e1.json','reproduce.sh','archive.sha256']):shutil.copy2(p,local/p.name)
package=out.parent/(out.name+'_delivery.tar.gz');assert not package.exists()
S.run(['tar','-czf',str(package),'-C',str(out.parent),out.name],check=True)
digest=hashlib.sha256(package.read_bytes()).hexdigest();package.with_suffix(package.suffix+'.sha256').write_text(digest+'  '+str(package)+'\n')
print(json.dumps(dict(out=str(out),package=str(package),sha256=digest,agent_new_observed_vs_e1=len(novel),local_reports=str(local)),indent=2),flush=True)
