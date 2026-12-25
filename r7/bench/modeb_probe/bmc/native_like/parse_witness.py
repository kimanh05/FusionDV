import sys
def inputs(path):
    ids, vals = {}, {}
    for line in open(path):
        f = line.split()
        if len(f) > 4 and f[0] == '$var' and f[4] in ('base', 'offset'):
            ids[f[3]] = f[4]
        if line.startswith('b') and len(f) == 2 and f[1] in ids:
            vals.setdefault(ids[f[1]], set()).add(int(f[0][1:], 2))
    return {k: sorted(hex(x) for x in v) for k, v in vals.items()}
for p in sys.argv[1:]:
    v = inputs(p)
    ok = [int(b,16)+int(o,16) for b in v.get('base',[]) for o in v.get('offset',[])]
    print(p, v, 'base+offset=', [hex(x) for x in ok], 'predicate_raw_target_0x80000201:', 0x80000201 in ok)
