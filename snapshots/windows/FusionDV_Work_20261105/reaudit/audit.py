from pathlib import Path
import csv, hashlib, json, re, sys
ROOT = Path(__file__).resolve().parents[1]
H = Path.home()
C = H/'riscv-tools/cva6-pulp-v1.0.0'
F = H/'fusiondv-cva6-integration-v110'
BASE = F/'reports/directed_standard_irq_followup_20261105'
OUT = ROOT/'reaudit'
CFG = 'core/include/cv64a6_imafdc_sv39_hpdcache_config_pkg.sv'
ACTUAL_CFG = 'core/include/cv64a6_imafdc_sv39_config_pkg.sv'
MAP = 'corev_apu/tb/ariane_soc_pkg.sv:39-62; corev_apu/tb/ariane_testharness.sv:529-538'

def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()

def rows(path):
    with path.open(encoding='utf-8-sig',newline='') as f:
        return list(csv.DictReader(f,delimiter='\t'))

def write(path, data):
    with path.open('w',encoding='utf-8',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(data[0]),delimiter='\t')
        w.writeheader()
        w.writerows(data)

def native(path):
    data={}
    for line in path.read_text().split('\n'):
        m=re.fullmatch(r"C '(.*)' (\d+)",line)
        if not m: continue
        key,n=m.groups()
        fields=dict(x.split('\x02',1) for x in key.split('\x01') if x)
        if fields.get('t')=='covergroup':
            bid=fields['h']
            assert bid not in data,bid
            data[bid]=(key,fields,int(n))
    return data

def run():
    o,v=(native(BASE/n) for n in ('observed.dat','validated.dat'))
    assert len(o)==2219 and o.keys()==v.keys()
    assert all(o[k][0]==v[k][0] for k in o)
    old=rows(ROOT/'standard_traps_exclusions_explained_vi.tsv')
    ids={x['bin'] for x in old}
    assert len(old)==len(ids)==479 and ids <= o.keys()
    native_ignore={b for b,(_,meta,_) in o.items() if meta.get('bin_type')=='ignore'}
    assert native_ignore=={x['bin'] for x in old if x['reason']=='NATIVE_IGNORE'}
    hidden=rows(ROOT.parent/'coverage_E0_20261104/coverign_exact_candidates.tsv')
    matches={}
    for h in hidden:
        bid=h['id']
        assert bid in o
        h['current_observed']=o[bid][2]
        h['current_validated']=v[bid][2]
        h['in_old_479']=int(bid in ids)
        h['source_matches']=int(sha(h['source'].rsplit(':',1)[0])==h['source_sha256'])
        matches.setdefault(bid,[]).append(h)
    out=[]
    source_hashes={}
    for x in old:
        bid=x['bin']
        _,meta,oc=o[bid]
        src=Path(meta['f'])
        source_hashes[str(src)]=sha(src)
        vc=v[bid][2]
        reason=x['reason']
        clas='SUSPECT/UNPROVEN'
        refs=x['source']
        note='Reinstate. Prior clause or MISS does not establish an invariant for this exact sample.'
        if reason=='NATIVE_IGNORE':
            clas='NATIVE_IGNORE'
            note='Retain native accounting. Separate ignore metadata from RTL reachability.'
            if '.issue_2' in bid:
                refs+='; core/include/ariane_pkg.sv:41; '+CFG+':59,88'
                note+=' ISSUE_WIDTH=1 constrains issue; NrCommitPorts=2 allows retire_2.'
            if 'not_cleared' in bid or 'mismatch' in bid:
                note+=' Diagnostic failure remains open.'
        elif reason=='INAPPLICABLE_BINARY_HI':
            clas='CONFIRMED_NA'
            note='Sampler zero-extends each named one-bit mstatus field, so sample value <= 1; this bin requires 2 or 3.'
            refs='src/cov/csr_cov.sv:69-85,127-168'
        elif reason in {'CLINT_ALIAS_NO_VTCPU_CONTROL_BLOCK','MODEL_UART_ADDRESS_NOT_ON_HARNESS','NO_CACHE_CONTROLLED_WINDOW','NO_SOC_WINDOW_IN_HARNESS'}:
            clas='TESTBENCH_LIMIT_ONLY'
            note='Reinstate. Ariane AXI map lacks the claimed VtCPU endpoint; address-based sampler or AXI error behavior can still be exercised.'
            refs+='; '+MAP
        elif reason=='HPM_SCENARIO_NOT_IMPLEMENTED':
            k=int(re.search(r'hpm\[(\d+)\]',bid).group(1))+3
            scenario=bid.split('_x_',1)[1]
            if scenario in {'read_returns0','write_ignored_readback0'}:
                assert 3<=k<=8
                note=f'Exact index {k}: HA_RD0/HA_WR_IGN_RB0 emitted only for k>8 in machine counter branch (and event RD0 only for 9..31). A real zero read from an implemented counter remains machine_read.'
            else:
                assert 9<=k<=31 and scenario in {'machine_read','machine_write','event_select_if_defined','lower_priv_allow_when_gates1','lower_priv_trap_when_required_gate0'}
                note=f'Exact index {k}: sampler emits {scenario} only for 3..8. Lower-privilege CSR accesses for {k} can still execute/trap in RTL; this exact model cross cannot sample them.'
            clas='CONFIRMED_NA'
            refs+='; src/cov/perf_cov.sv:145-171; core/perf_counters.sv:151-232; core/csr_regfile.sv:1420-1421,2184-2191,2217-2219'
        elif reason=='INAPPLICABLE_NO_SOURCE':
            clas='CONFIRMED_NA'
            note='LUI/AUIPC force src_ok=false; cp_operand_corner iff(ocls_v) is false for every sample.'
            refs='src/cov/rv64i_cov.sv:32,46-48,92-96'
        elif reason=='INAPPLICABLE_UNSIGNED_OPS':
            clas='CONFIRMED_NA'
            note='cp_signed_overflow_case iff accepts only DIV/REM/DIVW/REMW, excluding this exact unsigned opcode even for no_overflow.'
            refs='src/cov/m_ext_cov.sv:31-48,59-67'
        elif reason.startswith('OUT_OF_SCOPE_CUSTOM'):
            note='Reinstate pending explicit accounting scope and proof of exact sampler predicate. Spike cannot serve as an oracle for custom CSR semantics.'
        elif reason=='IMPOSSIBLE_COMPRESSED_OPERAND_FORM':
            refs+='; core/compressed_decoder.sv'
            note='Reinstate pending proof from decoder through mnemonic/operand classifier. The NOP HIT conflict rules out a blanket compressed-clause exclusion.'
            if any(h['ignore_clause']=='reg_only' and h['source_matches'] for h in matches.get(bid,[])):
                clas='CONFIRMED_NA'
                refs+='; src/cov/compressed_cov.sv:37,92-107'
                note='This register-only opcode is absent from the c_imm classifier whitelist. ic_v stays zero and cp_c_imm_class is unsampled.'
        elif reason=='INAPPLICABLE_MPP_H':
            refs+='; '+CFG+':35,103'
            note='Reinstate pending proof for every MPP update/sample path; RVH=0 alone establishes lack of H extension.'
        assert clas!='CONFIRMED_NA' or oc==vc==0
        candidate=matches.get(bid,[])
        out.append(dict(bin=bid,old_stage=x['stage'],old_reason=reason,classification=clas,
                        decision='exclude' if clas in {'CONFIRMED_NA','NATIVE_IGNORE'} else 'reinstate',
                        observed_count=oc,validated_count=vc,
                        native_source=f"{src}:{meta['l']}:{meta.get('n','')}",
                        source_sha256=source_hashes[str(src)],refs=refs,
                        coverign=' | '.join(f"{h['source']} {h['expression']}" for h in candidate),
                        active_config=ACTUAL_CFG,requested_config=CFG,condition=note,previous_explanation=x['explanation']))
    write(OUT/'audit_479.tsv',out)
    write(OUT/'coverign_review.tsv',hidden)
    excluded={x['bin'] for x in out if x['decision']=='exclude'}
    write(OUT/'frozen_policy.tsv',[dict(bin=b,decision='exclude' if b in excluded else 'include') for b in sorted(o)])
    write(OUT/'remaining_corrected.tsv',[dict(bin=b,observed_count=o[b][2],validated_count=v[b][2]) for b in sorted(o.keys()-excluded) if not v[b][2]])
    def score(ex):
        return [sum(o[b][2]>0 for b in o.keys()-ex),sum(v[b][2]>0 for b in v.keys()-ex),len(o)-len(ex)]
    pins=json.loads((BASE/'protected_sha256.json').read_text())
    pins.update({str(BASE/n):sha(BASE/n) for n in ('observed.dat','validated.dat','scope_exclusions.tsv')})
    c70=F/'reports/C70_traditional_20261105.zip'
    pins[str(c70)]=sha(c70)
    assert all(sha(p)==h for p,h in pins.items())
    (OUT/'protected_sha256.json').write_text(json.dumps(pins,indent=2)+'\n')
    facts=dict(old=score(ids),corrected=score(excluded),reinstated=len(ids-excluded),
               hidden_rows=len(hidden),hidden_unique=len(matches),
               hidden_hits=[h for h in hidden if h['current_observed']],
               special={b:[o[b][1],o[b][2],v[b][2]] for b in o if b.endswith(('.issue_2','.retire_2','.pmpcfg2_entries8_15'))})
    (OUT/'audit_summary.json').write_text(json.dumps(facts,indent=2)+'\n')
    print(facts)

if __name__=='__main__': run()


