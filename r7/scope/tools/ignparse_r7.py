import re, json, os, sys
SRC='/home/kiman/fusiondv-r7-wip/r7/build/src-r7/src/cov'


def strip_comments(txt):
    # keep line structure: replace comments by spaces
    txt=re.sub(r'/\*.*?\*/', lambda m: re.sub(r'[^\n]',' ',m.group(0)), txt, flags=re.S)
    return re.sub(r'//[^\n]*', lambda m: ' '*len(m.group(0)), txt)

TOK=re.compile(r"\s+|(?P<t>`?[A-Za-z_][A-Za-z_0-9]*(?:::[A-Za-z_][A-Za-z_0-9]*)*|\d*'[sS]?[bBdDhHoO][0-9a-fA-F_xXzZ]+|\d+|&&|\|\||==|!=|[{}\[\]():;,.=!+\-*$])")
def tokenize(txt):
    toks=[]; pos=0; line=1
    for m in TOK.finditer(txt):
        if m.start()!=pos: pass
        s=m.group(0)
        if m.group('t'):
            toks.append((s,line))
        line+=s.count('\n'); pos=m.end()
    return toks

def val(tok):
    t=tok
    if t.startswith('riscv::'): t=t[len('riscv::'):]
    m=re.fullmatch(r"(\d*)'[sS]?([bBdDhHoO])([0-9a-fA-F_]+)",t)
    if m:
        base={'b':2,'d':10,'h':16,'o':8}[m.group(2).lower()]
        return int(m.group(3).replace('_',''),base)
    if re.fullmatch(r'\d+',t): return int(t)
    return t  # symbolic enum name

def parse_vlist(toks,i):
    # toks[i]=='{' ; returns (set, i_after)
    assert toks[i][0]=='{',toks[i]
    i+=1; vals=set()
    while toks[i][0]!='}':
        if toks[i][0]==',': i+=1; continue
        if toks[i][0]=='[':
            j=i+1; lo=[]; hi=[]; cur=lo
            while toks[j][0]!=']':
                if toks[j][0]==':' and cur is lo: cur=hi
                else: cur.append(toks[j][0])
                j+=1
            if len(lo)==1 and len(hi)==1 and isinstance(val(lo[0]),int) and isinstance(val(hi[0]),int):
                vals.update(range(val(lo[0]),val(hi[0])+1))
            else:
                vals.add(('SYMRANGE',' '.join(lo),' '.join(hi)))
            i=j+1; continue
        vals.add(val(toks[i][0])); i+=1
    return vals,i+1

def parse_files():
    cgs={}
    for fn in sorted(os.listdir(SRC)):
        if not fn.endswith('.sv'): continue
        txt=strip_comments(open(os.path.join(SRC,fn)).read())
        txt=txt.replace(':\n',': \n')
        toks=tokenize(txt)
        i=0; cg=None
        while i<len(toks):
            t,l=toks[i]
            if t=='covergroup':
                cg={'name':toks[i+1][0],'file':fn,'line':l,'cps':{},'crosses':{}}; cgs[cg['name']]=cg; i+=2; continue
            if t=='endgroup': cg=None; i+=1; continue
            if cg and i+2<len(toks) and toks[i+1][0]==':' and toks[i+2][0] in ('coverpoint','cross'):
                name=t; kind=toks[i+2][0]; i+=3
                if kind=='coverpoint':
                    # skip expr until '{' at depth 0 (expr may contain {..} concat) -> find bins body: last '{' before bins keyword
                    depth=0; j=i
                    # find the body '{' : the '{' followed by a bins keyword
                    while True:
                        if toks[j][0]=='{' and toks[j+1][0] in ('bins','ignore_bins','illegal_bins','`CVA6_COV_NA_BINS','option','wildcard','}'):
                            break
                        j+=1
                    i=j+1; bins=[]
                    while toks[i][0]!='}':
                        kw,lk=toks[i]
                        if kw in ('bins','ignore_bins','illegal_bins','`CVA6_COV_NA_BINS'):
                            btype={'bins':'normal','ignore_bins':'ignore','illegal_bins':'illegal','`CVA6_COV_NA_BINS':'ignore'}[kw]
                            bn=toks[i+1][0]; i+=2; arr=False
                            if toks[i][0]=='[' and toks[i+1][0]==']': arr=True; i+=2
                            assert toks[i][0]=='=',(fn,lk,toks[i])
                            if toks[i+1][0]=='default': raise ValueError('default bin %s:%d'%(fn,lk))
                            vs,i=parse_vlist(toks,i+1)
                            assert toks[i][0]==';'; i+=1
                            if arr:
                                order=sorted(vs)  # Verilator enumerates [lo:hi] ascending
                                for k,v in enumerate(order):
                                    bins.append({'name':'%s[%d]'%(bn,k),'vals':{v},'type':btype,'line':lk,'macro':kw.startswith('`')})
                            else:
                                bins.append({'name':bn,'vals':vs,'type':btype,'line':lk,'macro':kw.startswith('`')})
                        else:
                            # option.xxx = ...;
                            while toks[i][0]!=';': i+=1
                            i+=1
                    cg['cps'][name]={'line':l,'bins':bins}; i+=1
                else:
                    items=[]
                    while toks[i][0] not in ('{',';'):
                        if toks[i][0]!=',': items.append(toks[i][0])
                        i+=1
                    decls=[]
                    if toks[i][0]=='{':
                        i+=1
                        while toks[i][0]!='}':
                            kw,lk=toks[i]
                            assert kw in ('bins','ignore_bins','illegal_bins','`CVA6_COV_NA_BINS'),(fn,lk,kw)
                            bn=toks[i+1][0]; assert toks[i+2][0]=='='
                            j=i+3; expr=[]
                            while toks[j][0]!=';': expr.append(toks[j]); j+=1
                            decls.append({'kind':kw,'name':bn,'line':lk,'end_line':toks[j][1],'expr':expr})
                            i=j+1
                    cg['crosses'][name]={'line':l,'items':items,'decls':decls}; i+=1
                continue
            i+=1
    return cgs

class SelParser:
    def __init__(s,toks,cg,cross): s.t=toks; s.i=0; s.cg=cg; s.cross=cross
    def peek(s): return s.t[s.i][0] if s.i<len(s.t) else None
    def eat(s,x=None):
        tok=s.t[s.i][0]
        if x: assert tok==x,(x,tok,s.t)
        s.i+=1; return tok
    def parse(s):
        r=s.orx(); assert s.i==len(s.t),s.t[s.i:]; return r
    def orx(s):
        r=s.andx()
        while s.peek()=='||': s.eat(); r=r|s.andx()
        return r
    def andx(s):
        r=s.unary()
        while s.peek()=='&&': s.eat(); r=r&s.unary()
        return r
    def unary(s):
        if s.peek()=='!': s.eat(); return s.universe()-s.unary()
        if s.peek()=='(': s.eat('('); r=s.orx(); s.eat(')'); return r
        s.eat('binsof'); s.eat('('); cp=s.eat(); b=None
        if s.peek()=='.': s.eat(); b=s.eat()
        s.eat(')')
        cpd=s.cg['cps'][cp]; normal=[x for x in cpd['bins'] if x['type']=='normal']
        sel=[x['name'] for x in normal if b is None or x['name']==b]
        if b is not None: assert sel,(cp,b)
        if s.peek()=='intersect':
            s.eat(); vs,ni=parse_vlist(s.t,s.i); s.i=ni
            sel=[x['name'] for x in normal if x['name'] in sel and (x['vals']&vs)]
            # sanity: symbolic intersect values must exist in some bin of the cp
            allv=set().union(*[x['vals'] for x in cpd['bins']])
            missing=vs-allv
            if missing: s.cross.setdefault('warn',[]).append('intersect values not in any bin of %s: %s'%(cp,sorted(map(str,missing))))
        d=s.cross['items'].index(cp)
        return {tup for tup in s.universe() if tup[d] in sel}
    def universe(s):
        import itertools
        lists=[[x['name'] for x in s.cg['cps'][c]['bins'] if x['type']=='normal'] for c in s.cross['items']]
        return set(itertools.product(*lists))

def load_obs(p='/home/kiman/fusiondv-r7-wip/evidence/wt_stage_f/observed.dat'):
    out={}
    for i,ln in enumerate(open(p),1):
        if not ln.startswith("C '"): continue
        j=ln.rindex("'")
        body=ln[3:j]; cnt=int(ln[j+1:].strip())
        d=dict(f.split('\x02',1) for f in body.split('\x01') if f)
        d['count']=cnt; d['dat_line']=i
        out[d['h']]=d
    return out
