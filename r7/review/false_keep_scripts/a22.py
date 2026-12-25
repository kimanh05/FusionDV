from load import *
import gzip,re,json
runs=load(); us=usable_runs(runs)
seen={}
dis={}
for r in us:
    d=R+'/r7/audit/'+r['sha'][:16]
    cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
    for x in cl:
        if x['kind']=='R': seen.setdefault(x['raw'],(x['mn'],r['ids'][0]))
    for l in gzip.open(d+'/spike.log.gz','rt',errors='replace'):
        m=re.match(r'core\s+0: 0x[0-9a-f]+ \(0x([0-9a-f]+)\) (\S+)',l)
        if m: dis[int(m[1],16)]=m[2]
print(len(seen),len(dis))
ALIAS={'li':'ADDI','mv':'ADDI','nop':'ADDI','ret':'JALR','jr':'JALR','j':'JAL','sext.w':'ADDIW','negw':'SUBW','neg':'SUB','not':'XORI','seqz':'SLTIU','snez':'SLTU','sltz':'SLT','sgtz':'SLT','beqz':'BEQ','bnez':'BNE','blez':'BGE','bgez':'BGE','bltz':'BLT','bgtz':'BLT','csrr':'CSRRS','csrw':'CSRRW','csrs':'CSRRS','csrc':'CSRRC','csrwi':'CSRRWI','csrsi':'CSRRSI','csrci':'CSRRCI','frcsr':'CSRRS','fscsr':'CSRRW','frrm':'CSRRS','fsrm':'CSRRW','fsrmi':'CSRRWI','frflags':'CSRRS','fsflags':'CSRRW','fsflagsi':'CSRRWI','fmv.s':'FSGNJ_S','fneg.s':'FSGNJN_S','fabs.s':'FSGNJX_S','fmv.d':'FSGNJ_D','fneg.d':'FSGNJN_D','fabs.d':'FSGNJX_D','rdcycle':'CSRRS','rdinstret':'CSRRS','rdtime':'CSRRS','jal':'JAL','jalr':'JALR','sfence.vma':'SFENCE_VMA','fence.i':'FENCE_I','zext.w':'ADD_UW','pause':'FENCE','fence.tso':'FENCE','unimp':'UNKNOWN','rev8':'REV8'}
C={'c.addi':'ADDI','c.li':'ADDI','c.mv':'ADD','c.add':'ADD','c.addi4spn':'ADDI','c.addi16sp':'ADDI','c.addiw':'ADDIW','c.lui':'LUI','c.lw':'LW','c.ld':'LD','c.sw':'SW','c.sd':'SD','c.lwsp':'LW','c.ldsp':'LD','c.swsp':'SW','c.sdsp':'SD','c.j':'JAL','c.jr':'JALR','c.jalr':'JALR','c.beqz':'BEQ','c.bnez':'BNE','c.slli':'SLLI','c.srli':'SRLI','c.srai':'SRAI','c.andi':'ANDI','c.and':'AND','c.or':'OR','c.xor':'XOR','c.sub':'SUB','c.addw':'ADDW','c.subw':'SUBW','c.nop':'ADDI','c.ebreak':'EBREAK','c.fld':'FLD','c.fsd':'FSD','c.fldsp':'FLD','c.fsdsp':'FSD'}
bad=collections.Counter(); ex={}
for raw,(mn,rid) in seen.items():
    s=dis.get(raw)
    if s is None: bad[('nodis',mn)]+=1; continue
    e=C.get(s) or ALIAS.get(s) or s.upper().replace('.','_')
    if e=='SFENCE_VMA': pass
    got=mn[2:]
    # lr/sc/amo with suffix .aq .rl
    e=re.sub(r'_(AQ|RL|AQRL)$','',e)
    if got!=e:
        bad[(s,mn)]+=1; ex[(s,mn)]=(hex(raw),rid)
print(bad.most_common(50)); print(list(ex.items())[:30])
