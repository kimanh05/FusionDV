import zipfile,xml.etree.ElementTree as E
from pathlib import Path
z=zipfile.ZipFile(Path(__file__).parent/'CVA6_Coverage_Matrix_v2.1_KimAnh_updated_20261028.xlsx')
for n in z.namelist():
 if n.endswith('.xml'):
  b=z.read(n)
  try:E.fromstring(b)
  except Exception as e:
   print(n,str(e));print(repr(b[3400:3680]));print([(hex(ord(c)),i) for i,c in enumerate(b.decode('utf8')) if ord(c)<32 and c not in '\r\n\t'][:10])
