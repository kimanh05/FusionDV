import json, zipfile, collections, re, hashlib, os
import ignparse_r7 as ip
W='/home/kiman/fusiondv-r7-wip'
S=json.load(open('stage1.json')); decls=S['decls']; cov=S['covered']
val=ip.load_obs(W+'/evidence/wt_stage_f/validated.dat')
for b,v in cov.items(): v['validated_count_stage_f']=val[b]['count'] if b in val else None
# build log COVERIGN
log=open(W+'/r7/build/build-r7.log').read().splitlines()
cw={}
for i,l in enumerate(log,1):
    m=re.match(r"%Warning-COVERIGN: .*/src/cov/(\S+?):(\d+):\d+: (.*)",l)
    if m: cw.setdefault(f"{m[1]}:{m[2]}",[]).append({'build_log_line':i,'msg':m[3]})
# 99 list
notes=json.load(open(W+'/r7/provenance/oracle_classes_notes.json'))['source_ignored_policy_included']
nb=notes['bins']
inc={b for b,v in cov.items() if v['policy']=='include'}
# HTML per-bin reasons
H=W+'/CVA6_Functional_Coverage_Detailed_Cross_Report_20261105_WT.html'
hl=open(H,encoding='utf-8').read().split('\n')[129]
hb={x['id']:x for x in json.loads(hl[hl.index('>')+1:hl.rindex('</script>')])['bins']}
z=zipfile.ZipFile(W+'/evidence/blind_c70_inputs.zip')
t=z.read('native_ignore.tsv').decode('utf-8-sig').splitlines()
ni={r[0]:dict(zip(t[0].split('\t'),r)) for r in (l.split('\t') for l in t[1:])}
z2=zipfile.ZipFile(W+'/evidence/C70_traditional_20261105.zip')
c=[l.split('\t') for l in z2.read('scope/coverign_exact_candidates.tsv').decode().splitlines()]
cand={r[0]:dict(zip(c[0],r)) for r in c[1:]}
rev=json.loads(z2.read('scope/coverign_review.json'))
for d in decls:
    d['verilator_coverign']=cw.get(d['id'],[])
    if d['scope']=='cross':
        d['verilator_honoured']=False
        d['native_presence']='all %d selected tuples present in observed.dat as normal cross bins (no bin_type field), line l=%d'%(d['n_covered'],d['cross_line'])
    else:
        ob=cov[d['covered'][0]]
        d['verilator_honoured']=True
        d['native_presence']='present with bin_type=ignore at observed.dat:%d; excluded from crosses (Verilator crosses only Normal bins)'%ob['observed_dat_line']
    d['policy_counts']=dict(collections.Counter(cov[b]['policy'] for b in d['covered']))
    d['observed_nonzero']={b:cov[b]['observed_count_stage_f'] for b in d['covered'] if cov[b]['observed_count_stage_f']}
    d['c70_candidates_tsv_rows']=sum(1 for b in d['covered'] if b in cand)
reasons={}
for b,v in cov.items():
    if v['policy']!='exclude': continue
    h=hb[b]
    r={'decl':v['decl'],'html_status':h['status'],'html_reason':h['reason'],'html_note':h['note'],'html_audit':h['audit'],'html_predicate':h['predicate'],
       'html_cite':'CVA6_Functional_Coverage_Detailed_Cross_Report_20261105_WT.html:130 (DATA json, bins[id=%s])'%b}
    if b in ni: r['native_ignore_tsv']={'cite':'evidence/blind_c70_inputs.zip:native_ignore.tsv','disposition':ni[b]['disposition'],'reason':ni[b]['reason']}
    if b in cand: r['c70_coverign_exact_candidates']={'cite':'evidence/C70_traditional_20261105.zip:scope/coverign_exact_candidates.tsv','disposition':cand[b]['disposition'],'source':cand[b]['source']}
    reasons[b]=r
# per-decl summary of reasons
by=collections.defaultdict(lambda: collections.Counter())
for b,r in reasons.items(): by[r['decl']][(r['html_reason'],r['html_note'])]+=1
reason_summary={k:[{'reason':a,'note':n,'bins':c} for (a,n),c in v.items()] for k,v in by.items()}
missing_c70=sorted(b for b in cov if cov[b]['native_bin_type']=='normal' and b not in cand)
out={
 'meta':{
  'generated':'2026-11-08','method':'python3 -B parse of compiled sampler sources r7/build/src-r7/src/cov/*.sv; SV select semantics (binsof/intersect/&&/||) evaluated over Normal-bin tuples; array bins b[]={[lo:hi]} named b[0..N-1] ascending (Verilator include/verilated_covergroup.cpp binName, src/V3Covergroup.cpp extractArrayValues)',
  'sources':{'samplers':W+'/r7/build/src-r7/src/cov','observed':W+'/evidence/wt_stage_f/observed.dat','observed_sha256':'c9d466e51513e5623bfcadd423e1f3998966022c112b99f9c7dbd4418da48e2f','policy':W+'/evidence/wt_stage_f/frozen_policy.tsv','policy_sha256':'92ed2f40c3865ed18d35af10201a431e203fe22771148c9b23c6c235128df00d','build_log':W+'/r7/build/build-r7.log'},
  'macro':'`CVA6_COV_NA_BINS expands to ignore_bins (cva6_cov_defines.svh:10-15); CVA6_COV_KEEP_NA not defined in r7/build/verilator_args.json nor src/cov/cva6_cov.f; confirmed by bin_type=ignore on coverpoint NA bins in observed.dat',
  'illegal_bins_declarations':0,
  'universe_check':'for all 15 crosses with declarations, parsed Normal-bin cartesian product == observed.dat records (names and Cb) exactly',
  'enum_aliasing_check':'enums used in intersects have no explicit/duplicate values (akind_e,acap_e,c_instr_e,cimm_e,creg_e,csr_class_e,stf_e,gdscn_e,hacc_e,xret_e,tchk_e,aperm_e; riscv::priv_lvl_t M=3,S=1,U=0 core/include/riscv_pkg.sv:64-67)'},
 'summary':{'declarations':len(decls),'cross_declarations':sum(d['scope']=='cross' for d in decls),'coverpoint_declarations':sum(d['scope']=='coverpoint' for d in decls),
   'covered_bins':len(cov),'covered_include':len(inc),'covered_exclude':len(cov)-len(inc),
   'policy_excluded_total':199,'policy_excludes_all_inside_covered_set':True,
   'covered_bins_with_nonzero_observed':{b:v['observed_count_stage_f'] for b,v in cov.items() if v['observed_count_stage_f']}},
 'declarations':decls,
 'covered_bins':cov,
 'differences_vs_99':{'listed':len(nb),'computed_include':len(inc),'extra_in_computed':sorted(inc-set(nb)),'missing_from_computed':sorted(set(nb)-inc),
   'wrong_line_attribution':{b:{'listed':nb[b],'computed':cov[b]['decl']} for b in nb if b in cov and nb[b]!=cov[b]['decl']},
   'listed_observed_ids_match':sorted(notes['observed_ids'])==sorted(b for b in inc if cov[b]['observed_count_stage_f'])},
 'already_excluded_reasons':{'per_bin':reasons,'per_declaration':reason_summary,
   'sources_checked':{'EXCLUSIONS.md':'packaging scope only (lines 1-7); no per-bin reasons','CAMPAIGN_RELEASE.md:26':'2219 native, 193 confirmed N/A + 6 native ignore removed, denominator 2020',
     'cva6_scope_accounting_20261104.py:13-20,59,66':'only BootROM (3) and aq/rl non-RAM (12) candidates; both left enabled (REVIEW); does not define the 199',
     'C70 zip scope/coverign_review.json':'88 COVERIGN warnings, all disposition REVIEW_EXACT_CROSS_INTENT; no automatic blanket exclusion',
     'C70 zip native_ignore.tsv':'NOT PRESENT in C70_traditional_20261105.zip; found in evidence/blind_c70_inputs.zip (loaded by fusiondv-cva6-integration-v110/tools/cva6_campaign_wt.py:86-90)',
     'C70 zip scope/coverign_exact_candidates.tsv':'287 rows; omits the 5 bins of the two `CVA6_COV_NA_BINS cross decls: '+', '.join(missing_c70)}}
}
os.makedirs(W+'/r7/scope',exist_ok=True)
json.dump(out,open(W+'/r7/scope/ignore_set.json','w'),indent=1,ensure_ascii=False,default=list)
print(json.dumps(out['summary'],indent=0)); print(json.dumps(out['differences_vs_99'])); print(missing_c70)
print({k:[(x['reason'],x['bins']) for x in v] for k,v in reason_summary.items()})
for d in decls: print(d['id'],d['verilator_honoured'],len(d['verilator_coverign']),d['policy_counts'],d['c70_candidates_tsv_rows'])
