    .section .text
    .globl  _start

_start:
    la      t0, trap_handler
    csrw    mtvec, t0

    csrr    t0, mstatus
    li      t1, 0x00003000       # set FS field to Dirty (0b11) so FP regs usable
    or      t0, t0, t1
    csrw    mstatus, t0
    csrw    fcsr, x0             # clear floating-point status

    # Relax PMP: one NAPOT entry covers the full address space to allow S-mode fetch/load/store
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1f             # R|W|X | A=NAPOT
    csrw    pmpcfg0, t0

    j       user_code

user_code:
li x13, 0x95d379e8389c4c34
li x14, 0x8fd9dfe28ebb95a9
li x15, 0x7412f6935c4ec18e
li x16, 0x8fbeb44f05f7dae2
li x17, 0xd7a3f002a44d7cc6
li x18, 0x9b6b4b5af4f42894
li x19, 0xbf9f36b6d56b5ad6
li x20, 0x9eac298a54591972
li x8, 0x72ba2b632219388e
fmv.d.x f13, x8
li x8, 0x1917ba88af22aca2
fmv.d.x f14, x8
li x8, 0x28189e7b30709604
fmv.d.x f15, x8
li x8, 0x58163cd924f289fc
fmv.d.x f16, x8
li x8, 0x7623deb2d5f3b2c9
fmv.d.x f17, x8
li x8, 0x4919d888f2151b4d
fmv.d.x f18, x8
li x8, 0x4205f80048189afa
fmv.d.x f19, x8
li x8, 0x5434277037cd8f3b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc8479d4773dff80
sd x10, 0(x9)
li x10, 0xf6d5f61fe483271c
sd x10, 8(x9)
li x10, 0x7711c74a77aa9706
sd x10, 16(x9)
li x10, 0x1f91b460bbb296a9
sd x10, 24(x9)
li x10, 0x9e02bff956f50e36
sd x10, 32(x9)
li x10, 0x9438e0af51ac7f7
sd x10, 40(x9)
li x10, 0x1e2f0cb1bc402fdd
sd x10, 48(x9)
li x10, 0x4a37c345bfdd1286
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919052
c.swsp x13, 4(sp)
fmaxm.s f19, f14, f14
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
divuw x14, x18, x13
fence.i
flt.d x16, f19, f15
csrrs x18, fflags, x0
addiw x19, x16, 952
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x18, x19, 688
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x20
mulw x14, x18, x17
flt.s x18, f16, f15
csrrs x15, fflags, x0
fltq.d x14, f19, f13
csrrs x16, fflags, x0
li x15, 10
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x17, mcause, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x20, x20, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli x14, x19, 50
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.d f16, f16, rdn
csrrs x17, fflags, x0
fence.i
fmadd.s f17, f16, f17, f14, rtz
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
and x18, x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -2926437277915024455 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -6772252258112294912 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f14, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x17, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x13, x19, x20
fnmsub.s f18, f14, f17, f16, rup
csrrs x14, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 5(x9)
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sub x15, x15, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x14, x13
remu x18, x14, x15
fence.i
li x9, 2415919034
flw f13, 0(x9)
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x20, dyn
csrrs x17, fflags, x0
srliw x13, x13, 5
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fence.i
fminm.s f13, f20, f16
csrrs x13, fflags, x0
fence.i
fcvt.s.wu f19, x19, rdn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 15(x11)
csrrs x14, fflags, x0
c.addw x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
srl x19, x17, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x13, fflags, 2
li x14, 9081359072872859493
li x14, 0 # SDModel boundary_value: integer boundary operand
csrrs x16, mscratch, x14
li x2, 2415919054
c.sdsp x13, 8(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fli.d f14, 0.5
csrrs x19, fflags, x0
fence io, ior
fclass.s x16, f16
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
subw x19, x19, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x18, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x13, x14
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x14, x16
fcvt.s.lu f18, x15, dyn
csrrs x18, fflags, x0
fence.i
fminm.d f14, f15, f19
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x15, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x15
c.addw x15, x13
froundnx.d f20, f18, rne
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 7
fcvt.d.l f14, x15, rup
csrrs x18, fflags, x0
fmaxm.s f18, f14, f17
csrrs x19, fflags, x0
fmul.d f16, f18, f14, rne
csrrs x15, fflags, x0
c.nop
fnmadd.s f18, f20, f20, f20, rdn
csrrs x18, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 13(x12)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x15, x13
and x17, x14, x18
c.srli x15, 35
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f15, f13, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.s x19, f17
csrrs x17, fflags, x0
fence.i
ori x14, x18, -103
fcvt.s.wu f18, x20, rdn
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
c.subw x14, x13
mulhu x16, x17, x19
feq.s x15, f16, f14
csrrs x17, fflags, x0
divw x13, x14, x15
li x10, 2415919053
c.ld x15, 8(x10)
li x17, 3753658630641454322
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrs x18, dscratch1, x17

exit:
    li      t0, 1                # report success
    la      t1, tohost
    sd      t0, 0(t1)
1:
    j       1b


.align 2
switch_to_s_mode:
    # Set up the page table: identity-map the 1GB region containing 0x80000000
    la      t0, pgtbl
    li      t1, (0x80000 << 10) | 0xCF # PPN=0x80000, full permissions
    sd      t1, 16(t0)

    # Write satp to enable paging (Sv39)
    li      t2, 8
    slli    t2, t2, 60
    srli    t1, t0, 12
    or      t2, t2, t1
    csrw    satp, t2
    sfence.vma

    # Set MPP to S-mode (1) and prepare for mret
    li      t0, ~(3 << 11)
    csrr    t1, mstatus
    and     t1, t1, t0
    li      t2, (1 << 11)
    or      t1, t1, t2
    csrw    mstatus, t1

    csrw    mepc, ra
    mret

.align 2
exit_s_mode:
    ecall                        # Trigger Environment Call (Cause 9)
    ret                          # Handler will actually adjust mepc to skip this spot


    .align  2
trap_handler:
    csrr    t0, mepc             # faulting PC
    csrr    t1, mcause           # trap cause
    csrr    t4, mtval

    # Extract the exception code
    slli    t5, t1, 1
    srli    t1, t5, 1

    # --- Added: handle requests to return to M-mode ---
    li      t3, 9                # Ecall from S-mode
    bne     t1, t3, check_page_fault
    # If it is an ecall, set MPP so mret returns to M-mode
    li      t2, 3 << 11
    csrs    mstatus, t2          # Set MPP to 3 (Machine)
    li      t2, 4                # Skip the ecall instruction
    j       update_mepc

check_page_fault:
    # --- Added: detect page faults (13 or 15) ---
    li      t3, 13
    beq     t1, t3, handle_as_normal_fault
    li      t3, 15
    beq     t1, t3, handle_as_normal_fault
    
    # If it's neither a page fault nor an ecall, fall back to the original logic
    j       original_logic

handle_as_normal_fault:
    # Page faults still need instruction-length decoding and skipping; reuse the original logic
    j       original_logic

original_logic:
    # Original logic: decode instruction length
    li      t2, 2                
    li      t3, 2                
    beq     t1, t3, illegal_len
    li      t3, 1                
    beq     t1, t3, instr_fault_len
    li      t3, 12               
    beq     t1, t3, instr_fault_len

    lhu     t4, 0(t0)
    j       decode_length

other_len:
    lhu     t4, 0(t0)
    j       decode_length

illegal_len:
    beqz    t4, other_len
    j       decode_length
    
instr_fault_len:
    li      t2, 4
    j       update_mepc

decode_length:
    andi    t4, t4, 3
    li      t3, 3
    bne     t4, t3, compressed_len
    li      t2, 4
    j       update_mepc

compressed_len:
    li      t2, 2

update_mepc:
    add     t0, t0, t2
    csrw    mepc, t0
    csrw    mcause, x0
    csrw    mtval, x0
    mret

    .section .data
    .balign 4096
pgtbl:
    .zero 4096
    

    .section .tohost,"aw",@progbits
    .align  6
    .globl  tohost
    .globl  fromhost
tohost:
    .dword  0
fromhost:
    .dword  0