from audit import C,OUT
import difflib,hashlib,json
p=C/'core/include'
a=p/'cv64a6_imafdc_sv39_config_pkg.sv'; b=p/'cv64a6_imafdc_sv39_hpdcache_config_pkg.sv'
diff=''.join(difflib.unified_diff(a.read_text().splitlines(True),b.read_text().splitlines(True),str(a),str(b)))
(OUT/'config_diff.patch').write_text(diff)
print(diff)
deps=(C/'work-ver-cov/Variane_testharness__ver.d').read_text()
assert str(a) in deps and str(b) not in deps
p=OUT/'build_provenance.json'
data=json.loads(p.read_text())
data.update(actual_config=str(a),requested_config=str(b),requested_config_is_build_dependency=False,
            actual_config_is_build_dependency=True,
            config_sha256={str(f):hashlib.sha256(f.read_bytes()).hexdigest() for f in (a,b)})
p.write_text(json.dumps(data,indent=2)+'\n')
