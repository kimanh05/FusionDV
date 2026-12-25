from audit import C,OUT,BASE,rows
import re
for p,a,b in [('src/cov/perf_cov.sv',145,195),('src/cov/rv64i_cov.sv',30,100),('src/cov/m_ext_cov.sv',25,93),('src/cov/cva6_cov_pkg.sv',110,192),('core/decoder.sv',800,858)]:
 print(p)
 for i,s in enumerate((C/p).read_text().splitlines(),1):
  if a<=i<=b: print(i,s)
for f in sorted((C/'work-ver-cov').glob('*')):
 if f.name.endswith(('__verFiles.dat','__ver.d')):
  line=next((x for x in f.read_text().splitlines() if x.startswith('C ')), '')
  print(f, re.findall(r'[^\s"]*(?:COVERIGN|CVA6_COV_KEEP_NA|cv64a6_imafdc_sv39_hpdcache|coverage-user)[^\s"]*',line))
