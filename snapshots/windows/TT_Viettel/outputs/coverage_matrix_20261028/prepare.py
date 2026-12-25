import json,csv,collections,hashlib,re
from pathlib import Path
import openpyxl
root=Path.cwd(); out=root/'outputs/coverage_matrix_20261028'; src=root/'coverage_campaign_merge_20261028T011248'
original=Path(r'C:\Users\kiman\AppData\Local\Temp\codex-file-preview-RZlAv2\CVA6_Coverage_Matrix_v2.1_KimAnh.xlsx')
w=openpyxl.load_workbook(original); s=w['Coverage Matrix']
def read(n): return list(csv.DictReader((src/n).open(encoding='utf-8-sig',newline='')))
bins=read('historical_round1g_bins.csv'); official=read('official_validated_bins.csv'); groups=read('historical_round1g_covergroups.csv'); tests=read('architectural_tests.csv')
assert len(bins)==len({b['bin'] for b in bins})==2275
assert sum(b['merged_status']=='HIT' for b in bins)==775
assert sum(b['merged_status']=='HIT' for b in official)==661
assert len(groups)==38
official={b['bin']:b for b in official}
evidence=collections.defaultdict(list)
for e in read('bin_source_test_seed.csv'):
 if e['campaign']=='architectural_valid': evidence[e['bin']].append(e)
testkeys={(t['test'],t['seed']) for t in tests if t['status']=='PASS' and t['included']=='True'}
assert len(testkeys)==201
features=[]; keys=collections.Counter()
for r in range(2,91):
 cg=s.cell(r,10).value; cps=re.findall(r'(?:cp_|cross_)\w+',s.cell(r,11).value or '')
 keys[(cg,tuple(sorted(cps)))]+=1
 features.append(dict(row=r,id=s.cell(r,1).value,cg=cg,cps=cps,oldComment=s.cell(r,24).value or ''))
for f in features:
 matches=[b for b in bins if b['covergroup']==f['cg'] and b['bin'].split('.')[1] in f['cps']]
 found={b['bin'].split('.')[1] for b in matches}
 f['mapped']=found==set(f['cps']) and keys[(f['cg'],tuple(sorted(f['cps'])))]==1
 f['names']=[b['bin'] for b in matches]; f['hit']=sum(b['merged_status']=='HIT' for b in matches); f['total']=len(matches)
 f['missing']=sorted(set(f['cps'])-found)
binrows=[]
for b in bins:
 ev=evidence[b['bin']]; assert all((e['test'],e['seed']) in testkeys for e in ev)
 parts=b['bin'].split('.',2)
 owners=[f['id'] for f in features if f['mapped'] and b['bin'] in f['names']]
 binrows.append([b['covergroup'],parts[1],b['bin'],b['merged_status'],int(b['merged_count']),b['baseline_status'],int(b['baseline_count']),b['architectural_status'],int(b['architectural_count']),official[b['bin']]['merged_status'],b['overlap']=='True',b['new_architectural']=='True','; '.join(owners) or 'CHƯA XÁC MINH MAPPING',len(ev),ev[0]['test'] if ev else '',ev[0]['seed'] if ev else '',ev[0]['coverage'] if ev else '', 'Historical Round1G: thiếu per-test PASS provenance' if b['baseline_status']=='HIT' else ''])
payload=dict(original=str(original),sheets=[dict(name=x.title,rows=x.max_row,cols=x.max_column) for x in w],features=features,bins=binrows,groups=groups,tests=tests,evidence=[e for es in evidence.values() for e in es],hashes={n:hashlib.sha256((src/n).read_bytes()).hexdigest() for n in ['summary.json','historical_round1g_bins.csv','official_validated_bins.csv','official_validated_covergroups.csv','historical_round1g_covergroups.csv','bin_source_test_seed.csv','architectural_tests.csv']})
(out/'data.json').write_text(json.dumps(payload,ensure_ascii=False),encoding='utf-8')
print(json.dumps(dict(bins=len(bins),hit=775,groups=38,mapped=sum(f['mapped'] for f in features),unmapped=[f['id'] for f in features if not f['mapped']],evidence=len(payload['evidence'])),ensure_ascii=False))
