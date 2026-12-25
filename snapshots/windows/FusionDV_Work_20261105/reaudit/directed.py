from pathlib import Path
import csv,json,shutil,sys
from audit import BASE,F,OUT,native,rows,sha,write
sys.path.insert(0,str(F/'tools'))
import directed_standard_traps_runner_20261105 as R
from oracle import evidence

def programs():
    for suffix,encoding in [('min',0x1001),('max',0x007d)]:
        for neg in [False,True]:
            yield 'cnop_'+suffix+('_negative' if neg else ''), [
                'li s0,0x1234','mv s1,s0',f'.2byte {encoding:#x}',
                'beq s0,s1,fail' if neg else 'bne s0,s1,fail',
            ],['cg_compressed.cross_c_alu_imm.c_nop_x_'+suffix+'_legal'],'hint'
    for neg in [False,True]:
        yield 'c_ebreak'+('_negative' if neg else ''), [
            'la t0,handler','csrw mtvec,t0','break_pc: .2byte 0x9002','j fail',
            '.balign 4','handler:','csrr t0,mcause','li t1,4' if neg else 'li t1,3',
            'bne t0,t1,fail','csrr t0,mepc','la t1,break_pc','bne t0,t1,fail',
        ],['cg_compressed.cp_c_ctrl_opcode.c_ebreak',
           'cg_exception.cp_instruction_exception_cause.cause3_breakpoint'],'trap'
    operations=[
        ('ANDI','andi s1,s0,7',7),('ORI','ori s1,s0,7',-1),
        ('SLL','sll s1,s0,t0',-8),('SLTI','slti s1,s0,1',1),
        ('SLT','slt s1,s0,t0',1),('SRAI','srai s1,s0,3',-1),
        ('SRA','sra s1,s0,t0',-1),('SRL','srl s1,s0,t0',0x1fffffffffffffff),
        ('XORI','xori s1,s0,7',-8),
    ]
    for op,insn,expected in operations:
        for neg in [False,True]:
            yield op.lower()+('_negative' if neg else ''),[
                'li s0,-1','li t0,3',insn,f'li s2,{expected}',
                'beq s1,s2,fail' if neg else 'bne s1,s2,fail',
            ],[f'cg_rv64i_alu.cross_opcode_operand.{op}_x_all_ones'],'alu'
    for neg in [False,True]:
        yield 'pmp_na4'+('_negative' if neg else ''), [
            'li t0,0x1f','csrw pmpcfg0,t0','csrr t1,pmpcfg0','bne t1,t0,fail',
            'li t2,0x17','csrw pmpcfg0,t2','csrr t1,pmpcfg0',
            'beq t1,t0,fail' if neg else 'bne t1,t0,fail','csrw pmpcfg0,zero',
        ],['cg_pmp.cp_na4_attempt_outcome.'+x for x in ('A_field_unchanged','no_trap','write_attempted')],'pmp'
    for reg,bit in [('mcycle',1),('minstret',4)]:
        stem='CY' if bit==1 else 'IR'
        stop='stops_cycle' if bit==1 else 'stops_instret'
        for neg in [False,True]:
            yield reg+('_negative' if neg else ''), [
                f'li t0,{bit}','csrs mcountinhibit,t0','csrr t1,mcountinhibit',
                'and t1,t1,t0','bne t1,t0,fail','li s0,0x1234',f'csrw {reg},s0',
                f'csrr s1,{reg}','addi zero,zero,0',f'csrr s2,{reg}',
                'bne s1,s0,fail','beq s1,s2,fail' if neg else 'bne s1,s2,fail',
                'csrc mcountinhibit,t0',f'csrr s1,{reg}','addi t2,t2,1',
                'addi t2,t2,1','addi t2,t2,1',f'csrr s2,{reg}','bgeu s1,s2,fail',
            ], [f'cg_perf.cp_counter_scenario.{reg}_{x}' for x in ('read','write')], reg
    for n in (3,4,5):
        for neg in [False,True]:
            ctr,event=hex(0xb00+n),hex(0x320+n)
            yield f'hpm{n}'+('_negative' if neg else ''), [
                f'csrw {event},zero','li t0,0x12345',f'csrw {ctr},t0',f'csrr t1,{ctr}',
                'beq t0,t1,fail' if neg else 'bne t0,t1,fail',
                'li t0,0x5a',f'csrw {ctr},t0',f'csrr t1,{ctr}','bne t0,t1,fail',
            ],[f'cg_perf.cp_hpm_scenario.hpm[{n-3}]_x_{x}' for x in ('machine_read','machine_write')], 'hpm'
    for neg in [False,True]:
        yield 'pmpcfg2'+('_negative' if neg else ''), [
            'csrr t1,0x3a2','bnez t1,fail','li t0,0x1f','csrw 0x3a2,t0',
            'csrr t1,0x3a2','beqz t1,fail' if neg else 'bnez t1,fail',
            'csrw 0x3a0,t0','csrr t1,0x3a0','bne t0,t1,fail','csrw 0x3a0,zero',
        ],['cg_pmp.cp_cfg_register.pmpcfg2_entries8_15'],'pmp'

def main():
    out=Path(sys.argv[1]).resolve()
    out.mkdir()
    R.fp.m.O=out
    shutil.copy2(BASE/'test.ld',out/'test.ld')
    pins=json.loads((OUT/'protected_sha256.json').read_text())
    assert all(sha(p)==h for p,h in pins.items())
    policy=rows(OUT/'frozen_policy.tsv')
    shutil.copy2(OUT/'frozen_policy.tsv',out/'frozen_policy.tsv')
    scope={x['bin'] for x in policy if x['decision']=='include'}
    obs,val=(R.cp.native((BASE/n).read_bytes()) for n in ('observed.dat','validated.dat'))
    ids={k:R.sc.prior.bin_id(k) for k in obs}
    assert len(ids)==2219
    def score():
        return [sum(n>0 and ids[k] in scope for k,n in d.items()) for d in (obs,val)]+[len(scope)]
    before=score()
    results=[]
    grouped={}
    for i,(name,body,targets,kind) in enumerate(programs()):
        assert set(targets)<=scope
        test=R.sc.prior.make_test(out,name,body,targets)
        if test['compile_returncode']:
            row=test
        else:
            test['spike_command'][-2]='--isa=rv64gc_zicntr_zihpm'
            if kind=='pmp': test['spike_command'].insert(-1,'--pmpregions=8')
            row=R.fp.run((i,test))
        row['negative']=name.endswith('_negative')
        row['kind']=kind
        row['target_hits']={}
        row['new_observed']=[]
        row['new_validated']=[]
        if row.get('coverage_eligible'):
            hits=R.cp.native(Path(row['coverage_output']).read_bytes())
            assert hits.keys()==obs.keys()
            row['target_hits']={ids[k]:n for k,n in hits.items() if n and ids[k] in targets}
            if not row['negative']:
                for k,n in hits.items():
                    if n and not obs[k] and ids[k] in scope: row['new_observed'].append(ids[k])
                    obs[k]+=n
        grouped.setdefault(name.removesuffix('_negative'),[]).append(row)
        results.append(row)
        R.fp.m.save(out/'results.json',results)
        print(name,row.get('strict_first_tohost'),row['target_hits'],flush=True)
    for pair in grouped.values():
        pos,neg=pair
        if not pos.get('strict_first_tohost') or not neg.get('strict_first_tohost'):
            continue
        pos['oracle']=evidence(pos,neg)
        if not pos['oracle']['passed'] or not pos.get('dut_completion') or pos.get('deviations'):
            continue
        for k,b in ids.items():
            if b not in pos['target_hits']: continue
            if not val[k]: pos['new_validated'].append(b)
            val[k]+=pos['target_hits'][b]
    R.fp.m.save(out/'results.json',results)
    R.sc.write_native(out/'observed.dat',obs)
    R.sc.write_native(out/'validated.dat',val)
    write(OUT/'remaining_after.tsv',[dict(bin=ids[k],observed_count=obs[k],validated_count=val[k]) for k in sorted(ids,key=ids.get) if ids[k] in scope and not val[k]])
    assert all(sha(p)==h for p,h in pins.items())
    R.fp.m.save(OUT/'directed_summary.json',dict(wsl_directory=str(out),before=before,after=score(),
                    tests=[{k:r.get(k) for k in ('name','target','strict_first_tohost','strict_first_mismatch','deviations','target_hits','oracle','new_observed','new_validated','directory','elf_sha256')} for r in results]))
    print(before,score(),flush=True)
if __name__=='__main__': main()



