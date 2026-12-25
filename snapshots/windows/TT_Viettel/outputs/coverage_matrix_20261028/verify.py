import json,zipfile,collections,math,datetime
from pathlib import Path
from xml.etree import ElementTree as E
import openpyxl
p=Path(__file__).parent
target=p/'CVA6_Coverage_Matrix_v2.1_KimAnh_updated_20261028.xlsx'
d=json.loads((p/'data.json').read_text(encoding='utf8'))
# Enforce requested black typography in conditional formats and theme too.
ns={'m':'http://schemas.openxmlformats.org/spreadsheetml/2006/main'}
with zipfile.ZipFile(target) as z: parts={n:z.read(n) for n in z.namelist()}
parts={n:b.replace(b"encoding='utf8'",b"encoding='utf-8'") if n.endswith('.xml') else b for n,b in parts.items()}
matrixxml=E.fromstring(parts['xl/worksheets/sheet2.xml'])
dates={f"T{f['row']}" for f in d['features'] if f['mapped']}
for c in matrixxml.findall('.//m:sheetData/m:row/m:c',ns):
 if c.get('r') in dates:
  for child in list(c):c.remove(child)
  c.set('t','n');E.SubElement(c,'{'+ns['m']+'}v').text=str((datetime.date(2026,10,28)-datetime.date(1899,12,30)).days)
 addr=c.get('r','')
 if addr.startswith('X') and 2<=int(addr[1:])<=90:
  for child in list(c):c.remove(child)
  c.set('t','inlineStr');E.SubElement(E.SubElement(c,'{'+ns['m']+'}is'),'{'+ns['m']+'}t').text=d['features'][int(addr[1:])-2]['oldComment']
 if addr.startswith('Y') or addr.startswith('Z'):
  r=int(addr[1:])
  if r>90:continue
  f=d['features'][r-2] if r>1 else None
  text=('Mapping native 20261028' if addr=='Y1' else 'Chi tiết bin native' if addr=='Z1' else ('KHỚP TÊN COVERPOINT' if f['mapped'] else 'CHƯA XÁC MINH MAPPING') if addr.startswith('Y') else 'Bin Details 2275: '+f['cg']+' | '+'; '.join(f['cps']))
  for child in list(c):c.remove(child)
  c.set('t','inlineStr');E.SubElement(E.SubElement(c,'{'+ns['m']+'}is'),'{'+ns['m']+'}t').text=text
parts['xl/worksheets/sheet2.xml']=E.tostring(matrixxml,encoding='utf-8',xml_declaration=True)
styles=E.fromstring(parts['xl/styles.xml'])
for color in styles.findall('.//m:fills/m:fill/m:patternFill/m:fgColor',ns):
 if color.get('rgb','')[-6:] in ['1F3864','17365D','1F4E78']:
  color.attrib.clear();color.set('rgb','FFD9E2F3')
for font in styles.findall('.//m:font',ns):
 name=font.find('m:name',ns)
 if name is not None: name.set('val','Times New Roman')
 color=font.find('m:color',ns)
 if color is None: color=E.SubElement(font,'{'+ns['m']+'}color')
 color.attrib.clear(); color.set('rgb','FF000000')
dash=E.fromstring(parts['xl/worksheets/sheet3.xml'])
for c in dash.findall('.//m:sheetData/m:row/m:c',ns):
 if c.get('r')=='B31':
  from copy import deepcopy
  xfs=styles.find('m:cellXfs',ns);xf=deepcopy(xfs[int(c.get('s','0'))]);xf.set('numFmtId','10');xf.set('applyNumberFormat','1');c.set('s',str(len(xfs)));xfs.append(xf);xfs.set('count',str(len(xfs)))
merges=dash.find('m:mergeCells',ns)
if merges is None:
 merges=E.Element('{'+ns['m']+'}mergeCells');dash.insert(list(dash).index(dash.find('m:sheetData',ns))+1,merges)
for r in [42,43,44]:
 ref=f'B{r}:E{r}'
 if not any(m.get('ref')==ref for m in merges):E.SubElement(merges,'{'+ns['m']+'}mergeCell',{'ref':ref})
merges.set('count',str(len(merges)))
parts['xl/worksheets/sheet3.xml']=E.tostring(dash,encoding='utf-8',xml_declaration=True)
parts['xl/styles.xml']=E.tostring(styles,encoding='utf-8',xml_declaration=True)
for number,ref in [(6,'A1:R2276'),(7,'A1:R1501'),(8,None)]:
 key=f'xl/worksheets/sheet{number}.xml'; t=E.fromstring(parts[key]); data=t.find('m:sheetData',ns)
 if number==8:ref='A1:I'+str(max(int(r.get('r')) for r in data))
 if t.find('m:autoFilter',ns) is None:
  af=E.Element('{'+ns['m']+'}autoFilter',{'ref':ref});t.insert(list(t).index(data)+1,af)
 parts[key]=E.tostring(t,encoding='utf-8',xml_declaration=True)
for key in [n for n in parts if n.startswith('xl/theme/') and n.endswith('.xml')]:
 t=E.fromstring(parts[key]); a={'a':'http://schemas.openxmlformats.org/drawingml/2006/main'}
 for font in t.findall('.//a:fontScheme//a:latin',a):font.set('typeface','Times New Roman')
 parts[key]=E.tostring(t,encoding='utf-8',xml_declaration=True)
tmp=target.with_suffix('.tmp.xlsx')
with zipfile.ZipFile(tmp,'w',zipfile.ZIP_DEFLATED) as z:
 for n,b in parts.items():z.writestr(n,b)
tmp.replace(target)
with zipfile.ZipFile(target) as z: assert z.testzip() is None
w=openpyxl.load_workbook(target); v=openpyxl.load_workbook(target,data_only=True); orig=openpyxl.load_workbook(d['original'])
assert w.sheetnames[:4]==orig.sheetnames
rows=list(v['Bin Details 2275'].values)[1:]
assert len(rows)==2275 and len({r[2] for r in rows})==2275
assert collections.Counter(r[3] for r in rows)=={'HIT':775,'MISS':1500}
assert len(list(v['Miss Bins Review'].values))-1==1500
assert [[x if x is not None else '' for x in r] for r in rows]==d['bins']
assert v['Coverage Summary 20261028']['B2'].value==2275
assert v['Coverage Summary 20261028']['B3'].value==775
assert v['Coverage Summary 20261028']['B4'].value==1500
assert math.isclose(v['Coverage Summary 20261028']['B5'].value,775/2275)
assert v['Coverage Summary 20261028']['B11'].value==363
for f in d['features']:
 r=f['row'];s=v['Coverage Matrix']
 if f['mapped']:
  assert (s[f'Q{r}'].value,s[f'R{r}'].value)==(f['total'],f['hit'])
  assert math.isclose(s[f'S{r}'].value,f['hit']/f['total'])
 else:assert s[f'Q{r}'].value is None and s[f'R{r}'].value is None
for i,g in enumerate(d['groups'],22):
 s=v['Coverage Summary 20261028']
 assert [s.cell(i,j).value for j in range(1,5)]==[g['covergroup'],int(g['total']),int(g['merged_hit']),int(g['miss'])]
 assert math.isclose(s.cell(i,5).value,int(g['merged_hit'])/int(g['total']))
changed=[]
for sh in orig:
 for row in sh:
  for c in row:
   new=w[sh.title][c.coordinate]
   allowed=(sh.title=='Coverage Matrix' and ((2<=c.row<=90 and c.column in [17,18,19,20,21,24]) or c.column>=25)) or (sh.title=='Dashboard' and (c.coordinate in ['A28','B29','B30','B31'] or c.row>=42))
   if c.value!=new.value and not allowed:changed.append([sh.title,c.coordinate,str(c.value),str(new.value)])
assert not changed,changed[:10]
objects=[]
for sh in orig:
 x=w[sh.title]
 assert len(sh.data_validations.dataValidation)==len(x.data_validations.dataValidation),(sh.title,'validation')
 assert len(sh.conditional_formatting)==len(x.conditional_formatting),(sh.title,'conditional formatting')
 assert sh.freeze_panes==x.freeze_panes,(sh.title,'panes')
 assert set(str(r) for r in sh.merged_cells.ranges).issubset(set(str(r) for r in x.merged_cells.ranges))
 objects.append([sh.title,len(x.data_validations.dataValidation),len(x.conditional_formatting),x.freeze_panes])
errors=[]; formulas=0
for sh in w:
 for row in sh:
  for c in row:
   if c.value is None:continue
   assert c.font.name=='Times New Roman',(sh.title,c.coordinate,c.font.name)
   assert c.font.color and c.font.color.type=='rgb' and c.font.color.rgb[-6:]=='000000',(sh.title,c.coordinate,'font color')
   if c.data_type=='f':
    formulas+=1
    val=v[sh.title][c.coordinate]
    if val.data_type=='e': errors.append([sh.title,c.coordinate,val.value])
assert not errors,errors
result=dict(bins=2275,hit=775,miss=1500,covergroups=38,coverage=775/2275,formulas=formulas,formula_errors=errors,original_content_preserved=True,objects=objects,font='Times New Roman / black',zip_integrity='PASS',output=str(target.resolve()))
(p/'verification.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8')
print(json.dumps(result,ensure_ascii=False,indent=2))
