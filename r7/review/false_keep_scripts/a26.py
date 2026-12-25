from load import *
import gzip,re,json
runs=load(); us=usable_runs(runs)
res=dict(led['results']);res.update(led['new_eligible'])
PM=set(range(0x3b0,0x3b8))|{0x3a0}
MAP=[(r'cg_core_config\.cp_xlen',{0x301}),(r'cg_core_config\.cp_translation_mode_support\.Sv39',{0x180}),(r'cg_pa_width\.',PM),
(r'cg_pmp\.cp_(pmp_mode|napot|bit0|highbit)',PM),(r'cg_pmp\.cp_pmp_(permission|priority)',PM),(r'cg_sv39\.cp_(satp|ppn|asid)',{0x180}),(r'cg_sv39\.cp_tvm_vmop_scenario\.TVM1',{0x300,0x100}),(r'cg_sv39\.cp_pte_permission',{0x180}),
(r'cg_trap_context\.(cp_scratch|cross_scratch)',{0x340,0x140}),(r'cg_trap_vector\.cp_vector_csr\.stvec',{0x105}),(r'cg_trap_vector\.cp_vector_mode\.Vectored',{0x305,0x105}),(r'cg_trap_vector\.cross_vector_mode_csr_kind\.Vectored_x_stvec',{0x105}),
(r'cg_wfi\.cp_tsr_sret_scenario\.TSR1',{0x300,0x100}),(r'cg_wfi\.cp_tw_wfi_scenario\.(M_WFI_TW1|lower_priv_WFI_TW1)',{0x300,0x100}),(r'cg_fp_ctrl\.cp_fs_state',{0x300,0x100}),(r'cg_fp_ctrl\.cp_rm',{2,3}),(r'cg_fp_ctrl\.cp_fflags',{1,3}),
(r'cg_csr\.cross_status_field_value\.(SUM|MXR|MPRV)_x_value_1',{0x300,0x100}),(r'cg_csr\.cross_status_field_value\.FS',{0x300,0x100}),(r'cg_trap_context\.cp_delegation_scenario\.U_exception_delegated',{0x302}),(r'cg_trap_context\.cp_target_priv\.S',{0x302,0x303}),(r'cg_exception\.cp_target_priv\.S',{0x302,0x303})]
pc={}
def P(r):
    i=r['ids'][0]
    if i not in pc:
        d=R+'/r7/audit/'+r['sha'][:16]
        cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
        pc[i]=collections.Counter(x['addr'] for x in oracle.committed_stream(cl) if x['kind']=='P')
    return pc[i]
bad=[]; n=0
for b,v in res.items():
    if v['verdict']!='KEEP': continue
    for pat,cs in MAP:
        if re.match(pat,b):
            n+=1
            sp=[r for r in us if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)]
            good=[r for r in sp if any(P(r)[c] for c in cs)]
            if not good: bad.append((b,len(sp)))
            elif len(good)<len(sp): pass
            break
print(n,'bad',bad)
# DYN rounding-mode bins
cnt={}
for b,v in res.items():
    if v['verdict']=='KEEP' and '.cp_rounding_mode.' in b:
        cnt[b]=v['supporters']
print(len(cnt),cnt)
