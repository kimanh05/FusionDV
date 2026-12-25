import ignparse_r7 as ip, json, csv, collections
c=ip.parse_files(); o=ip.load_obs()
pol={}
for i,ln in enumerate(open('/home/kiman/fusiondv-r7-wip/evidence/wt_stage_f/frozen_policy.tsv'),1):
    p=ln.rstrip('\n').split('\t')
    if i==1: continue
    pol[p[0]]=(p[1],i)
decls=[]; covered={}; multi=collections.defaultdict(list)
for g in c.values():
    for xn,x in g['crosses'].items():
        for d in x['decls']:
            sp=ip.SelParser(d['expr'],g,x); tups=sp.parse()
            bins=sorted(f"{g['name']}.{xn}."+'_x_'.join(t) for t in tups)
            eff='ignore_bins' if d['kind']!='bins' else 'bins'
            decls.append({'id':f"{g['file']}:{d['line']}",'file':g['file'],'line':d['line'],'end_line':d['end_line'],
              'covergroup':g['name'],'scope':'cross','cross':xn,'cross_line':x['line'],'cross_items':x['items'],
              'name':d['name'],'keyword':d['kind'],'effective_keyword':eff,
              'expr':' '.join(t for t,_ in d['expr']),'covered':bins,'n_covered':len(bins),'warnings':x.get('warn',[])})
            for b in bins: multi[b].append(f"{g['file']}:{d['line']}")
    for cpn,cp in g['cps'].items():
        for b in cp['bins']:
            if b['type']=='normal': continue
            h=f"{g['name']}.{cpn}.{b['name']}"
            # value overlap with normal bins (SV: ignored values removed from normal bins too)
            ov=[nb['name'] for nb in cp['bins'] if nb['type']=='normal' and nb['vals']&b['vals']]
            decls.append({'id':f"{g['file']}:{b['line']}",'file':g['file'],'line':b['line'],'end_line':b['line'],
              'covergroup':g['name'],'scope':'coverpoint','coverpoint':cpn,'coverpoint_line':cp['line'],
              'name':b['name'],'keyword':'`CVA6_COV_NA_BINS' if b['macro'] else b['type']+'_bins','effective_keyword':b['type']+'_bins',
              'values':sorted(map(str,b['vals'])),'overlapping_normal_bins':ov,'covered':[h],'n_covered':1})
            multi[h].append(f"{g['file']}:{b['line']}")
for d in decls:
    for b in d['covered']:
        ob=o.get(b)
        covered.setdefault(b,{'decl':multi[b][0] if len(multi[b])==1 else multi[b],
            'decls_all':multi[b],
            'policy':pol.get(b,(None,None))[0],'policy_tsv_line':pol.get(b,(None,None))[1],
            'observed_count_stage_f':ob['count'] if ob else None,'in_native_universe':ob is not None,
            'observed_dat_line':ob['dat_line'] if ob else None,'native_l':ob['l'] if ob else None,
            'native_bin_type':ob.get('bin_type','normal') if ob else None,'Cb':ob.get('Cb') if ob else None})
json.dump({'decls':decls,'covered':covered},open('stage1.json','w'),indent=1,default=list)
print(len(decls),len(covered),collections.Counter(v['policy'] for v in covered.values()))
print('multi',{k:v for k,v in multi.items() if len(v)>1})
for d in decls: print(d['id'],d['name'],d['n_covered'],d.get('warnings'), collections.Counter(covered[b]['policy'] for b in d['covered']))
