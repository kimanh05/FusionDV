"""Read-only applicability review overlay; never a routing registry or denominator edit."""
import json,csv,hashlib,collections
from pathlib import Path
ROOT=Path.cwd();OUT=ROOT/'r7/review/applicability_202_memory_fence_20261111'
source=ROOT/'r7/review/observed_metric_audit_20261111/results_final/unobserved_271.json'
holes=json.loads(source.read_text())
regions={'RAM':(0x80000000,0x10000000,0x8000000),'CC':(0x8000000,0x10000,0x8000),'UART':(0x10020000,0x1000,0x800),'PLIC':(0xc000000,0x4000000,0x2000000),'CLINT':(0x2000000,0x10000,0x8000),'control':(0x2010000,0x1000,0x800),'reset':(0x110000,0x1000,0x800),'clock':(0x100000,0x1000,0x800),'peripheral':(0x1000,0x1000,0x800),'BOOTROM':(0x10000,0x10000,0x8000)}
files=['r7/target_registry/v1/registry.tsv',str(source.relative_to(ROOT)),'r7/build/verilator_args.json','r7/build/build_dut.sh','r7/build/out-r7/Variane_native_signature','r7/knowledge/known_issues.json','evidence/WT_BUG_LEDGER_VI.md','evidence/r6/inputs/Pasted text(20261106-012445).txt','evidence/r6/inputs/Pasted markdown (3).md','evidence/r6/inputs/Pasted markdown (2)(2).md']
files+=['r7/build/src-r7/'+p for p in ['core/decoder.sv','core/commit_stage.sv','core/controller.sv','core/csr_regfile.sv','core/cva6.sv','core/include/cv64a6_imafdc_sv39_config_pkg.sv','src/cov/cva6_cov_pkg.sv','src/cov/fence_t_cov.sv','src/cov/memory_map_cov.sv','src/cov/cva6_cov_bind.sv','corev_apu/tb/ariane_soc_pkg.sv','corev_apu/tb/ariane_testharness.sv','vendor/pulp-platform/axi/src/axi_xbar.sv','vendor/pulp-platform/axi/src/axi_err_slv.sv','core/cache_subsystem/wt_axi_adapter.sv','work-ver-cov-scoped-hpdcfg/Variane_testharness__verFiles.dat','work-ver-cov-scoped-hpdcfg/Variane_testharness___024root.h']]
rows=[]
for h in holes:
 if h['feature_group'] not in ('cg_memory_map','cg_fence_t'):continue
 b=h['bin_id'];tail=b.split('.')[-1];r=next((r for r in regions if tail.startswith(r+'_') or tail==r),None)
 acc=tail.rsplit('_x_',1)[-1] if '_x_' in tail else 'ANY_ELIGIBLE'
 boundary='end_minus_1' if 'end_minus_1' in tail else 'middle' if 'middle' in tail else 'start'
 addr=None
 if r:
  base,size,mid=regions[r];addr=base+(size-1 if boundary=='end_minus_1' else mid if boundary=='middle' else 0)
 status='UNRESOLVED';why='Needs semantic/configuration contract review';hardware='UNRESOLVED';slave='N/A';action='Review target contract before execution'
 if h['feature_group']=='cg_fence_t':
  hardware='CONFIRMED_IMPLEMENTED_DECODE_EXECUTION_CSR_AND_SAMPLER_BINDING'
  why='RTL and compiled model implement FENCE.T; experimental custom scope conflicts with TP044/045 and prior directed exclusions. No authorization inferred from inclusion in denominator.'
  action='Resolve custom experimental scope; if approved, directed CSR/opcode/FSM selfcheck, no generic Spike equivalence'
 elif r:
  missing=r in ('CC','UART','reset','clock','peripheral')
  slave=('NO matching physical slave at sampled address; xbar DECERR route' if missing else 'CLINT window alias, not separate control device' if r=='control' else 'PLIC decoder; register holes/read/write semantics require offset review' if r=='PLIC' else 'CLINT registers; reserved offsets require review' if r=='CLINT' else 'BOOTROM read-only axi2mem' if r=='BOOTROM' else 'DRAM SRAM backing aliases physical address bits')
  if r=='PLIC' and addr==0x0fffffff:
   slave='Outside PLIC end-exclusive0x0fffffff; xbar DECERR, sampler boundary mismatch'
  hardware='CONFIRMED_PINNED_MAP_AND_SAMPLER'
  if acc=='X' and r!='BOOTROM':
   status='IN_SCOPE_EXECUTABLE';why='Plan explicitly X_denied; outside ExecuteRegion => instruction access fault before slave. No MMIO peripheral success required; sampler accepts cause1 fetch trap with translation off.'
   action='M-mode expected cause1/epc handler, save/restore PMP; no arbitrary peripheral write'
  elif r=='BOOTROM' and acc in ('W','AMO'):
   status='IN_SCOPE_EXECUTABLE';why='Plan W/AMO denied. Locked NAPOT PMP denial at real ROM before bus yields store access fault, accepted by sampler. Tests PMP-denied request, not ROM write hardware response.'
   action='Explicit locked NAPOT setup, no TOR lower-bound mutation; expected cause7; restore by reset'
  elif acc=='LRSC':
   why='Plan LRSC-denied differs from unconditional physical atomic support; LR PMP fault/readonly paths affected by KI060/071. SC and LR share sampler label; contract not proven.'
  elif missing:
   status='IN_SCOPE_NEEDS_TESTBENCH';why='Requirement allows R/W/AMO, but sampled address has no such functional slave. Xbar DECERR exists; actual AXI error cannot be silently relabeled allowed device behavior.'
   action='Review platform requirement; add/configure approved slave model or adapt verification plan in separate approved revision'
  else:
   why='Decoder exists but boundary register/ROM instruction, access class and outcome contract not fully established. Mere request/retire does not establish functional PASS.'
 elif tail=='access_fault':
  status='IN_SCOPE_EXECUTABLE';hardware='CONFIRMED_PMP_AND_SAMPLER';why='cp_outcome fault accepts cause1/5/7 with boundary/window; X-denied CLINT/PLIC route suffices without slave access.';action='Reuse expected fetch-fault at boundary'
 elif tail in ('error','beyond_RAM_fetch_bus_error_case'):
  why='Bus-error response and monitor exist. Bin samples bus response only in beyond sampler RAM fetch trap; PMA can block outside actual RAM before AXI. Temporal OBS_WINDOW does not establish causal attribution.';hardware='CONFIRMED_ERROR_SLAVE_MONITOR; COMBINED_SCENARIO_UNPROVEN'
 elif 'debug_region' in tail:
  why='Debug physical region exists, debug_disable=1 and prior debug exclusions; memory special bin experimental scope not automatically same as excluded cg_debug.'
 elif tail=='unmapped_data_access_fault':
  why='Xbar DECERR observable, but SI-UNMAPPED archived RTL retire vs Spike access fault; core exception contract blocked/unresolved, not peripheral-only exclusion.'
 rows.append(dict(bin_id=b,feature_group=h['feature_group'],classification=status,classification_basis='PROPOSED_REVIEW; not a scope approval',hardware_evidence=hardware,region=r or 'scenario/CSR',boundary=boundary if r else '',address=hex(addr) if addr is not None else 'see exact predicate',access_type=acc,ownership='CORE custom extension' if h['feature_group']=='cg_fence_t' else 'CORE access/PMP/exception + external AXI testbench',slave=slave,access_support=('EXPECTED_FETCH_ACCESS_FAULT_BEFORE_SLAVE; no successful X required' if acc=='X' and r!='BOOTROM' else 'EXPECTED_PMP_STORE_ACCESS_FAULT_BEFORE_ROM' if r=='BOOTROM' and acc in ('W','AMO') else 'NO_FUNCTIONAL_SLAVE_FOR_ALLOWED_ACCESS; DECERR only' if r in ('CC','UART','reset','clock','peripheral') and acc in ('R','W','AMO') else 'REGISTER_OR_PROTOCOL_SPECIFIC_UNPROVEN; no universal peripheral AMO/LRSC support'),error_response='CONFIRMED xbar internal DECERR, GPIO axi_err_slv; not equivalent to core exception',sampler_observable=json.dumps(h['trigger'],ensure_ascii=False),known_issues=json.dumps(h.get('known_issues',[]),ensure_ascii=False),reason=why,next_change=action,sources='r7/build/src-r7/'+('core/decoder.sv:1381;core/commit_stage.sv:207;core/controller.sv:312;src/cov/fence_t_cov.sv:110;src/cov/cva6_cov_bind.sv:48' if h['feature_group']=='cg_fence_t' else 'src/cov/memory_map_cov.sv:96-155;src/cov/cva6_cov_pkg.sv:171;corev_apu/tb/ariane_testharness.sv:528-569;core/include/cv64a6_imafdc_sv39_config_pkg.sv:140')))
assert len(rows)==202
assert collections.Counter(r['feature_group'] for r in rows)=={'cg_memory_map':134,'cg_fence_t':68}
with (OUT/'review_202.tsv').open('w') as f:
 w=csv.DictWriter(f,fieldnames=list(rows[0]),delimiter='\t');w.writeheader();w.writerows(rows)
(OUT/'review_202.json').write_text(json.dumps(rows,ensure_ascii=False,indent=2))
summary=dict(total=202,by_status=dict(collections.Counter(r['classification'] for r in rows)),by_group={g:dict(collections.Counter(r['classification'] for r in rows if r['feature_group']==g)) for g in ('cg_memory_map','cg_fence_t')},production_denominator=1935,confirmed_exclusions=0,review_denominator_no_new_exclusions=1935,scope_decisions_pending=True)
(OUT/'summary.json').write_text(json.dumps(summary,indent=2))
(OUT/'input_hashes.json').write_text(json.dumps({p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in files},indent=2))
print(json.dumps(summary,indent=2))
