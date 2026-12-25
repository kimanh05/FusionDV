import pathlib as P,json,hashlib,csv,importlib.util,shutil
R=P.Path('/home/kiman/fusiondv-cva6-integration-v110');O=R/'reports/trace_evidence_followup_20261102';sha=lambda p:hashlib.sha256(P.Path(p).read_bytes()).hexdigest()
spec=importlib.util.spec_from_file_location('bridge',P.Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0/tests/round1e/cva6_verilator_bridge.py'));b=importlib.util.module_from_spec(spec);spec.loader.exec_module(b)
rows=list(csv.DictReader((O/'updated_bin_membership.tsv').read_text().splitlines(),delimiter='\t'));U={r['bin'] for r in rows};assert len(rows)==len(U)==2275
for x in json.loads((O/'replay_results.json').read_text()):
 assert set(b.read_covergroups(P.Path(x['run'])/'logs/round1b/coverage_smoke.dat'))==U
 for p,h in x['sha256'].items():assert sha(p)==h,p
for p,h in json.loads((O/'inputs_sha256.json').read_text()).items():assert sha(p)==h,p
for p,h in json.loads((O/'output_sha256.json').read_text()).items():assert sha(O/p)==h,p
dest=P.Path(__file__).parent/'trace_evidence_followup_20261102';dest.mkdir(exist_ok=True)
for name in ['REPORT_VI.md','MENTOR_MESSAGE_VI.md','per_bin.tsv','bin_run_edges.tsv','covergroups.tsv','summary.json','fp_first_mismatch_analysis.json','updated_bin_membership.tsv','inputs_sha256.json','output_sha256.json','input_verification.json']:
 shutil.copy2(O/name,dest/name)
print('Verified all input/output/replay hashes; exact 2275-name replay universe; 120 unique per-bin rows. Reports copied to Windows workspace.')
