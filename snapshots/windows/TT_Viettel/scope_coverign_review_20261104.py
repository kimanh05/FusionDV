#!/usr/bin/env python3
"""Enumerate exact native cross bins selected by simple SV ignore expressions.

Conservative parser: unsupported syntax is unresolved, never a wildcard waiver.
The output is review-only and cannot alter coverage enabled flags.
"""
import csv, hashlib, importlib.util, itertools, json, re
from pathlib import Path
R=Path.home()/'fusiondv-cva6-integration-v110';C=Path.home()/'riscv-tools/cva6-pulp-v1.0.0';O=R/'reports/scope_continue_20261104'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def clean(v):
    v=v.strip()
    m=re.fullmatch(r"(?:\d+)?'([bdh])([0-9a-fA-F]+)",v)
    if m:return str(int(m[2],{'b':2,'d':10,'h':16}[m[1]]))
    return v
def values(expr):
    out=[]
    for v in expr.split(','):
        m=re.fullmatch(r'\s*\[(\d+):(\d+)\]\s*',v)
        if m:
            a,b=map(int,m.groups())
            if b<a or b-a>1024:raise ValueError('unsupported range')
            out.extend(str(i) for i in range(a,b+1))
        else:out.append(clean(v))
    return out
def block(text,start):
    par=0;opening=None
    for k in range(start,len(text)):
        c=text[k]
        if c=='(':par+=1
        elif c==')':par-=1
        elif c=='{' and par==0:opening=k;break
        elif c==';' and par==0:return None
    if opening is None:return None
    depth=1
    for k in range(opening+1,len(text)):
        if text[k]=='{':depth+=1
        elif text[k]=='}':depth-=1
        if depth==0:return opening,k,text[opening+1:k]
    raise ValueError('unclosed source block')
def atom(expr,cpvalues,selection):
    m=re.fullmatch(r'\s*binsof\((\w+)(?:\.(\w+))?\)\s*(?:intersect\s*\{([^}]+)\})?\s*',expr)
    if not m:raise ValueError('unsupported ignore expression: '+expr)
    cp,bn,vals=m.groups()
    if cp not in selection:raise ValueError('unknown coverpoint '+cp)
    selected=selection[cp]
    if bn is not None:return selected==bn
    if vals is None:return True
    if selected not in cpvalues.get(cp,{}):raise ValueError('unknown bin value: '+cp+'.'+selected)
    return bool(cpvalues[cp][selected] & set(values(vals)))
def main():
    spec=importlib.util.spec_from_file_location('br',C/'tests/round1e/cva6_verilator_bridge.py');br=importlib.util.module_from_spec(spec);spec.loader.exec_module(br)
    cov=C/'logs/coverage_scope_smoke_retry_20261104/logs/round1b/coverage_smoke.dat';bins=br.read_covergroups(cov)
    hitfiles=[]
    for p in (O/'runs').glob('*/checkpoint.json'):
        q=json.loads(p.read_text())['result']
        if q['coverage_eligible']:hitfiles.append(Path(q['coverage_output']))
    counts=br.merge_covergroups([br.read_covergroups(p) for p in hitfiles]) if hitfiles else bins
    entries=[];clauses=[]
    for file in sorted((C/'src/cov').glob('*.sv')):
        raw=file.read_text();text=re.sub(r'//[^\n]*',lambda m:' '*len(m[0]),raw)
        for gm in re.finditer(r'covergroup\s+(\w+)\b(.*?)endgroup',text,re.S):
            group=gm[1];body=gm[2];base=gm.start(2);cpvalues={}
            for pm in re.finditer(r'(\w+)\s*:\s*coverpoint\b',body):
                blk=block(body,pm.end())
                if not blk:continue
                cpvalues[pm[1]]={}
                for bm in re.finditer(r'\bbins\s+(\w+)\s*(\[\s*\])?\s*=\s*\{([^}]+)\}',blk[2]):
                    expanded=values(bm[3])
                    if bm[2]:
                        for j,value in enumerate(expanded):cpvalues[pm[1]][bm[1]+'['+str(j)+']']={value}
                    else:cpvalues[pm[1]][bm[1]]=set(expanded)
            for xm in re.finditer(r'(\w+)\s*:\s*cross\s+([\w\s,]+)',body):
                cross=xm[1];cps=[z.strip() for z in xm[2].strip().split(',')];blk=block(body,xm.end())
                if not blk:continue
                actual=[bid for bid in bins if bid.startswith(group+'.'+cross+'.')]
                for im in re.finditer(r'ignore_bins\s+(\w+)\s*=\s*([^;]+);',blk[2]):
                    name,expr=im.groups();line=text[:base+blk[0]+1+im.start()].count('\n')+1
                    record={'group':group,'cross':cross,'ignore_clause':name,'expression':' '.join(expr.split()),'file':str(file),'line':line,'source_sha256':sha(file),'status':'ENUMERATED_REVIEW_ONLY','selected_count':0}
                    selected=[]
                    try:
                        for bid in actual:
                            names=bid.split('.',2)[2].split('_x_')
                            if len(names)!=len(cps):raise ValueError('cross dimension mismatch '+bid)
                            selection=dict(zip(cps,names))
                            # All expressions currently reviewed are conjunctions. Reject OR/with.
                            terms=expr.split('&&')
                            if all(atom(term,cpvalues,selection) for term in terms):selected.append(bid)
                    except ValueError as e:record.update(status='UNRESOLVED_NOT_EXCLUDED',error=str(e));selected=[]
                    record['selected_count']=len(selected);clauses.append(record)
                    for bid in selected:entries.append({'id':bid,'group':group,'cross':cross,'ignore_clause':name,'source':str(file)+':'+str(line),'source_sha256':sha(file),'expression':record['expression'],'current_hits':counts[bid],'disposition':'REVIEW_ONLY_HIT_CONFLICT' if counts[bid]>0 else 'REVIEW_ONLY_EXPLICIT_IGNORE_INTENT','reason':'Exact native bin selected by model ignore expression; validate sampler/RTL reachability and contract before applying. COVERIGN alone is not a bug waiver.'})
    with (O/'coverign_exact_candidates.tsv').open('w',newline='') as f:
        keys=['id','group','cross','ignore_clause','source','source_sha256','expression','current_hits','disposition','reason'];w=csv.DictWriter(f,fieldnames=keys,delimiter='\t');w.writeheader();w.writerows(entries)
    (O/'coverign_exact_review.json').write_text(json.dumps({'status':'REVIEW_ONLY_NO_ACCOUNTING_CHANGES','model':br.model_fingerprint(bins),'clauses':clauses,'entries':entries,'unique_candidate_bins':len({x['id'] for x in entries}),'hit_conflict_bins':len({x['id'] for x in entries if x['current_hits']>0})},indent=2)+'\n')
    print(json.dumps({'clauses':len(clauses),'unresolved':[x for x in clauses if x['status'].startswith('UNRESOLVED')],'unique_candidate_bins':len({x['id'] for x in entries}),'hit_conflicts':sum(x['current_hits']>0 for x in entries)}))
if __name__=='__main__':main()
