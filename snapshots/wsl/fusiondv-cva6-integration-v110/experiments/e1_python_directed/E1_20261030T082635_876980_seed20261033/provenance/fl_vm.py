"""FL-056..062 directed VM checks, independent selfchecks, no trace diff."""
from .generator import DirectedCase, wrap

PRE = '''
    .option norvc
    csrw mie, zero
    csrw medeleg, zero
    li t0, 0x20000
    csrc mstatus, t0
    csrw satp, zero
    csrw pmpcfg0, zero
    li t0, 0x24000000
    csrw pmpaddr0, t0
    li t0, 15
    csrw pmpcfg0, t0
'''
TABLES = '''
.section .vmdata,"aw",@progbits
.balign 4096
vm_root: .zero 4096
vm_l1: .zero 4096
vm_l0: .zero 4096
vm_page_a: .zero 4096
vm_page_b: .zero 4096
'''
INIT = '''
    la t0, vm_l1
    srli t0, t0, 12
    slli t0, t0, 10
    ori t0, t0, 1
    la t1, vm_root
    sd t0, 8(t1)
    la t0, vm_l0
    srli t0, t0, 12
    slli t0, t0, 10
    ori t0, t0, 1
    la t1, vm_l1
    sd t0, 0(t1)
    la t0, vm_root
    srli t0, t0, 12
    li t1, 0x8123400000000000
    or t0, t0, t1
    csrw satp, t0
    csrr t1, satp
    bne t0, t1, fail
    li s4, 0x40000000
'''

def pte(page,flags,reg='t0'):
    return f'    la {reg}, {page}\n    srli {reg}, {reg}, 12\n    slli {reg}, {reg}, 10\n    ori {reg}, {reg}, {flags}\n'

def access(op,label):
    # Effective S-mode data access; instruction fetch remains M physical.
    return f'''
    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
{label}:
    {op}
    li t4, 0x20000
    csrc mstatus, t4
'''

def fl_vm_case(index,rng):
    if index==0:
        body=PRE+'''    la t0, unexpected_trap
    csrw mtvec, t0
    csrr t0, satp
    bnez t0, fail
'''
        vals=[0,(1<<44)-1]+[1<<i for i in range(44)]
        asids=[0,0xffff]+[1<<i for i in range(16)]
        for mode in [0,8]:
            for ppn in vals:
                v=(mode<<60)|ppn
                body+=f'    li t0, 0x{v:016x}\n    csrw satp, t0\n    csrr t1, satp\n    bne t1, t0, fail\n'
            for asid in asids:
                v=(mode<<60)|(asid<<44)|0x80008
                body+=f'    li t0, 0x{v:016x}\n    csrw satp, t0\n    csrr t1, satp\n    bne t1, t0, fail\n'
        old=(8<<60)|(0x1234<<44)|0x80008
        body+=f'    li s0, 0x{old:016x}\n    csrw satp, s0\n'
        for v in [(15<<60)|(0x4321<<44)|0x80008,(15<<60)|(0x1234<<44)|0x80009,(15<<60)|(0x4321<<44)|0x80009]:
            body+=f'    li t0, 0x{v:016x}\n    csrw satp, t0\n    csrr t1, satp\n    bne t1, s0, fail\n'
        body+='    csrw satp, zero\n    sfence.vma x0, x0\n    j pass\n.balign 4\nunexpected_trap:\n    j fail\n'
        return DirectedCase('fl_vm_000_satp_patterns_warl','fl_vm',wrap(body),
            {'fl_ids':['FL-056','FL-058'],'testplan_ids':['TP-032'],'cov_ids':['COV-063','COV-064'],
             'checker':'Full SATP readback in Bare/Sv39:44 PPN bits,16 ASID bits,zero/allones; unsupported MODE15 changes ASID/PPN/both, whole CSR unchanged',
             'limitation':'M-mode CSR tests only; arbitrary root PPN never used for translation; MODE15 representative, not all unsupported encodings'})
    if index==1:
        body=PRE+'''    la t0, unexpected_trap
    csrw mtvec, t0
'''+INIT+'''    la t0, vm_page_a
    li s10, 0x1122334455667788
    sd s10, 0(t0)
    la t0, vm_page_b
    li s11, 0x6677889911223344
    sd s11, 0(t0)
'''
        for i,scope in enumerate(['x0, x0','s4, x0','x0, s1','s4, s1']):
            body+=pte('vm_page_a',0xc7)+'    la s6, vm_l0\n    sd t0, 0(s6)\n    fence rw, rw\n    sfence.vma x0, x0\n'
            body+=access('ld t2, 0(s4)',f'old_{i}')+'    bne t2, s10, fail\n'
            body+=pte('vm_page_b',0xc7)+'    sd t0, 0(s6)\n    fence rw, rw\n'
            body+=access('ld t2, 0(s4)',f'before_fence_{i}')+f'''    beq t2, s10, before_ok_{i}
    bne t2, s11, fail
before_ok_{i}:
    li s1, 0x1234
    sfence.vma {scope}
'''
            body+=access('ld t2, 0(s4)',f'new_{i}')+'    bne t2, s11, fail\n'
            body+=access('sd s10, 8(s4)',f'store_{i}')+'    la t0, vm_page_b\n    ld t1, 8(t0)\n    bne t1, s10, fail\n'
        body+='    csrw satp, zero\n    sfence.vma x0, x0\n    j pass\n.balign 4\nunexpected_trap:\n    li t0, 0x20000\n    csrc mstatus, t0\n    j fail\n'
        return DirectedCase('fl_vm_001_sfence_mapping','fl_vm',wrap(body)+TABLES,
            {'fl_ids':['FL-057','FL-061'],'testplan_ids':['TP-033','TP-034'],'cov_ids':['COV-065','COV-068'],
             'checker':'3-level4KiB S-effective data translation; each4 SFENCE forms must observe new mapping; before-fence old/new both legal; store verifies target PA',
             'asid':0x1234,'va':'0x40000000','limitation':'MPRV S data only; no S-mode instruction/TVM, no requirement to preserve non-target TLB entries'})
    if index==2:
        body=PRE+'''    la t0, ad_handler
    csrw mtvec, t0
'''+INIT
        for i,(flags,cause,fix,store) in enumerate([(0x87,13,64,False),(0x87,15,64,True),(0x47,15,128,True)]):
            body+=f'''    li s5, 0
    la t0, vm_page_a
    li s11, 0x1122334455667788
    sd s11, 0(t0)
    li s10, 0x6677889911223344
'''+pte('vm_page_a',flags,'s7')+f'''    la s6, vm_l0
    sd s7, 0(s6)
    fence rw, rw
    sfence.vma x0, x0
    li s3, {cause}
    li s8, {fix}
    la s2, ad_site_{i}
    la s9, retry_setup_{i}
retry_setup_{i}:
'''+access('sd s10, 0(s4)' if store else 'ld t2, 0(s4)',f'ad_site_{i}')+f'''    li t0, 1
    bne s5, t0, fail
    la t0, vm_page_a
    ld t1, 0(t0)
    bne t1, {'s10' if store else 's11'}, fail
'''
            if not store:body+='    bne t2, s11, fail\n'
            body+='    ld t0, 0(s6)\n    or t1, s7, s8\n    bne t0, t1, fail\n'
        body+='''    csrw satp, zero
    sfence.vma x0, x0
    j pass
.balign 4
ad_handler:
    li t0, 0x20000
    csrc mstatus, t0
    bnez s5, fail
    csrr t0, mcause
    bne t0, s3, fail
    csrr t0, mepc
    bne t0, s2, fail
    csrr t0, mtval
    bne t0, s4, fail
    ld t0, 0(s6)
    bne t0, s7, fail
    la t0, vm_page_a
    ld t1, 0(t0)
    bne t1, s11, fail
    or t0, s7, s8
    sd t0, 0(s6)
    fence rw, rw
    sfence.vma x0, x0
    li s5, 1
    csrw mepc, s9
    li t0, 0x1800
    csrs mstatus, t0
    mret
'''
        return DirectedCase('fl_vm_002_ad_data_fault_retry','fl_vm',wrap(body)+TABLES,
            {'fl_ids':['FL-057','FL-059','FL-061','FL-064','FL-065','FL-067'],'testplan_ids':['TP-033','TP-034'],
             'cov_ids':['COV-065','COV-066','COV-068'], 'checker':'A0 load/store and D0 store exact cause/PC/VA; unchanged PTE and data on fault; software repair,fence,retry exactly1 fault; expected memory and PTE on success',
             'limitations':'MPRV effective S data only; fetch A0 is separate test; Spike must use software-managed AD semantics'})
    if index==3:
        body=PRE+'''    la t0, fetch_handler
    csrw mtvec, t0
'''+INIT+pte('vm_page_a',0x0b,'s7')+'''    la s6, vm_l0
    sd s7, 0(s6)
    la t0, vm_page_a
    li t1, 0xffffffff
    sw t1, 0(t0)
    fence rw, rw
    fence.i
    sfence.vma x0, x0
    li s5, 0
    csrw mepc, s4
    li t0, 0x21800
    csrc mstatus, t0
    li t0, 0x800
    csrs mstatus, t0
    mret
fetch_done:
    li t0, 2
    bne s5, t0, fail
    ld t0, 0(s6)
    ori t1, s7, 64
    bne t0, t1, fail
    j pass
.balign 4
fetch_handler:
    li t0, 0x20000
    csrc mstatus, t0
    csrr t0, mepc
    bne t0, s4, fail
    csrr t0, mstatus
    li t1, 0x1800
    and t0, t0, t1
    li t1, 0x800
    bne t0, t1, fail
    bnez s5, fetch_after_retry
    csrr t0, mcause
    li t1, 12
    bne t0, t1, fail
    csrr t0, mtval
    bne t0, s4, fail
    ld t0, 0(s6)
    bne t0, s7, fail
    ori t0, s7, 64
    sd t0, 0(s6)
    fence rw, rw
    sfence.vma x0, x0
    li s5, 1
    mret
fetch_after_retry:
    li t0, 1
    bne s5, t0, fail
    csrr t0, mcause
    li t1, 2
    bne t0, t1, fail
    csrr t0, mtval
    li t1, 0xffffffff
    bne t0, t1, fail
    li s5, 2
    csrw satp, zero
    sfence.vma x0, x0
    la t0, fetch_done
    csrw mepc, t0
    li t0, 0x1800
    csrs mstatus, t0
    mret
'''
        return DirectedCase('fl_vm_003_ad_fetch_fault_retry','fl_vm',wrap(body)+TABLES,
            {'fl_ids':['FL-057','FL-059','FL-061','FL-063','FL-067'],'testplan_ids':['TP-033','TP-034'],
             'cov_ids':['COV-065','COV-066','COV-068'],'checker':'S-mode A0 fetch exact cause12/PC/VA and unchanged PTE, software A repair/fence/retry; illegal instruction landing marker proves subsequent fetch with exact cause2/PC/encoding; MPP=S checked',
             'limitations':'single4KiB instruction mapping; illegal landing instruction is intentional success oracle'})
    raise ValueError('fl_vm has4 scenarios')
