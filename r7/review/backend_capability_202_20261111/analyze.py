"""Offline backend capability overlay, no generator/replay calls or registry writes."""
import csv,json,hashlib,sys,collections
from pathlib import Path
ROOT=Path.cwd();OUT=ROOT/'r7/review/backend_capability_202_20261111'
sys.path.insert(0,str(ROOT/'fusiondv-cva6-integration-v110/tools'))
import cva6_state_proxy_v120 as state
base=ROOT/'r7/review/applicability_202_memory_fence_20261111/review_202.json'
rows=json.loads(base.read_text());props=sorted(state.PROPERTIES)
assert not {r['bin_id'] for r in rows}&set(props)
paths=[str(base.relative_to(ROOT)),'BAO_CAO_APPLICABILITY_MEMORY_FENCE_20261111_VI.md','r7/target_registry/v1/registry.tsv','r7/build/verilator_args.json','r7/build/out-r7/Variane_native_signature',
'fusiondv-cva6-integration-v110/tools/fusiondv_backends.py','fusiondv-cva6-integration-v110/tools/cascade_cva6_handoff_v2.py','fusiondv-cva6-integration-v110/tools/cva6_state_proxy_v120.py','fusiondv-cva6-integration-v110/tools/cva6_pmp_formal.py','fusiondv-cva6-integration-v110/tools/cva6_fp_cast_formal.py','fusiondv-cva6-integration-v110/configs/backend_capabilities.json',
'riscv-tools/DRVFuzz-cva6-rv64imafdc/DRVFuzz/src/impls/cva6/config.rs','riscv-tools/DRVFuzz-cva6-rv64imafdc/DRVFuzz/src/riscv_impls_vec.rs','riscv-tools/DRVFuzz-cva6-rv64imafdc/DRVFuzz/src/instruction.rs','riscv-tools/DRVFuzz-cva6-rv64imafdc/DRVFuzz/configs/rv64_fusiondv.toml',
'riscv-tools/cascade-meta/fuzzer/cascade/randomize/pickmemop.py','riscv-tools/cascade-meta/fuzzer/cascade/randomize/pickstoreaddr.py','riscv-tools/cascade-meta/fuzzer/cascade/randomize/pickisainstrclass.py','riscv-tools/cascade-meta/fuzzer/cascade/basicblock.py','riscv-tools/cascade-meta/fuzzer/cascade/privilegestate.py']
result=[]
for r in rows:
 b=r['bin_id'];fence=r['feature_group']=='cg_fence_t'
 generic=b in ('cg_memory_map.cp_bus_response.error','cg_memory_map.cp_outcome.access_fault','cg_memory_map.cp_special_region_scenario.beyond_RAM_fetch_bus_error_case','cg_memory_map.cp_special_region_scenario.unmapped_data_access_fault')
 status='UNRESOLVED' if generic else 'UNSUPPORTED'
 drv='No custom opcode/CSR generator path for FENCE.T' if fence else 'Bounded RAM-only data addresses; no exposed MMIO/fetch-deny/PMP target setup; RV64 omits atomics'
 cas='No custom opcode/CSR binding for FENCE.T' if fence else 'MemoryView inside BOOT+memsize; privileges/exceptions disabled; AMO weights zero; no boundary/MMIO/deny selector'
 if generic:
  drv+='; generic incidental fault cannot be ruled out, but no supported scenario/replay evidence'
  cas+='; generic incidental fault cannot be ruled out, but no supported scenario/replay evidence'
 result.append(dict(bin_id=b,feature_group=r['feature_group'],sampler_condition=r['sampler_observable'],applicability_review=r['classification'],applicability_caveat=r['classification_basis'],address=r['address'],access_type=r['access_type'],drvfuzz_support=status,drvfuzz_reason=drv,cascade_support=status,cascade_reason=cas,bmc_proxy_support='UNSUPPORTED',bmc_reason='No exact registered property; PROPERTIES intersection with202 is empty',external_testbench_stimulus='Target dependent: '+r['slave']+'; core fault may precede bus, lack of backend path remains separate',custom_instruction_required='YES for opcode/field/effect/activity bins; CSR/trigger cases require custom CSR/context, not necessarily opcode' if fence else 'NO',current_execution='NO_VERIFIED_BACKEND_SCENARIO; no live replay proposed',source_evidence='DRV: impls/cva6/config.rs:81-115; riscv_impls_vec.rs:535; instruction.rs:487; Cascade: pickmemop.py:33; pickstoreaddr.py:17; pickisainstrclass.py:24,103; fusiondv_backends.py:128; BMC: cva6_state_proxy_v120.py:137-151',testcase_evidence='No generator+replay+target-hit evidence established for this exact bin; direct custom CSR live01 is not backend evidence'))
with (OUT/'backend_mapping_202.tsv').open('w') as f:
 w=csv.DictWriter(f,fieldnames=list(result[0]),delimiter='\t');w.writeheader();w.writerows(result)
(OUT/'backend_mapping_202.json').write_text(json.dumps(result,ensure_ascii=False,indent=2))
summary={g:{backend:dict(collections.Counter(r[backend+'_support'] for r in result if r['feature_group']==g)) for backend in ('drvfuzz','cascade','bmc_proxy')} for g in ('cg_memory_map','cg_fence_t')}
(OUT/'summary.json').write_text(json.dumps(dict(counts=summary,registered_bmc_properties=props,exact_backend_scenarios_verified=0,exact_backend_scenarios_supported_unverified=0),indent=2))
(OUT/'input_hashes.json').write_text(json.dumps({p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in paths},indent=2))
print(json.dumps(summary,indent=2))
