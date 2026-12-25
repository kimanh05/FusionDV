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
li x13, 0x14b4e2d26623638d
li x14, 0x45f1a023eaeb6129
li x15, 0x3a352891c3a25cd3
li x16, 0x1b694d337b7548c5
li x17, 0x2a489aa0e6c3facd
li x18, 0x1b343beddf5be880
li x19, 0x37debc19565da6a3
li x20, 0x1c5d0503b77f94cf
li x8, 0x813b4f8201d2a300
fmv.d.x f13, x8
li x8, 0x8cdc5f1387e69192
fmv.d.x f14, x8
li x8, 0xb779921495b71789
fmv.d.x f15, x8
li x8, 0x8fed6441b68e148b
fmv.d.x f16, x8
li x8, 0x4cc9c1edfb9ea09e
fmv.d.x f17, x8
li x8, 0x3415d32fd73e55fb
fmv.d.x f18, x8
li x8, 0x5225eff41f60f6da
fmv.d.x f19, x8
li x8, 0xb6bbc2a6d50a9eef
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3593ff53dadea580
sd x10, 0(x9)
li x10, 0x1a81347d94dc10ed
sd x10, 8(x9)
li x10, 0xf187812b260a4370
sd x10, 16(x9)
li x10, 0x1e712d0d78bb0c4
sd x10, 24(x9)
li x10, 0x9f0a45ae4a593c0f
sd x10, 32(x9)
li x10, 0x24aa5ef44ea6dcc3
sd x10, 40(x9)
li x10, 0x14a2b5efeafaf388
sd x10, 48(x9)
li x10, 0xc2e68eda24324947
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
subw x15, x18, x14
flt.d x18, f17, f17
csrrs x16, fflags, x0
c.li x20, -20
li x9, 2415919055
fsw f17, 15(x9)
csrrs x13, fflags, x0
fnmsub.d f13, f13, f13, f15, rup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x14, x17
fcvt.d.wu f18, x15
csrrs x19, fflags, x0
csrrsi x20, mscratch, 6
fsgnjx.s f14, f16, f15
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1597843349 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2065700195 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f20, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x20, f16, f16
csrrs x17, fflags, x0
c.li x17, -22
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.s f16, f16, f18
csrrs x18, fflags, x0
fence.i
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 1(x9)
csrrs x14, fflags, x0
fence.i
fround.s f19, f14, dyn
csrrs x20, fflags, x0
fsub.s f15, f20, f14, dyn
csrrs x14, fflags, x0
fcvt.s.w f20, x18, dyn
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x20, dyn
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 35
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 23
fltq.s x16, f16, f20
csrrs x14, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 1(x11)
csrrs x16, fflags, x0
remuw x15, x17, x19
fmin.s f20, f17, f16
csrrs x19, fflags, x0
fence.i
csrrsi x17, fcsr, 19
li x2, 2415919049
c.lwsp x19, 16(sp)
fence.i
divu x16, x17, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sltiu x15, x14, -864
li x20, 0 # SDModel boundary_value: integer boundary operand
srai x20, x20, 47
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srli x19, x18, 16
divuw x16, x13, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x13, x15, x15
remw x20, x16, x18
li x11, 2415919048
lh x16, 15(x11)
sltiu x19, x20, 337
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f20, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f18, f20, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x8)
mulhu x18, x15, x15
fsgnj.d f17, f14, f19
csrrs x17, fflags, x0
fleq.d x15, f18, f20
csrrs x19, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -2851713401128435349 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2911314138510405916 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x20, x20, x14
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 16(x8)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rup
csrrs x19, fflags, x0
c.addi x15, 1
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x16, -1923
sub x17, x16, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, rtz
csrrs x14, fflags, x0
mulhsu x18, x13, x18
li x8, 2415919034
fsw f15, 9(x8)
csrrs x16, fflags, x0
divu x19, x16, x16
fmv.d.x f20, x19
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sub x13, x17, x14
c.addw x13, x13
and x20, x14, x16
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x15, x13
c.li x13, -18
fmsub.s f17, f19, f13, f20, rdn
csrrs x17, fflags, x0
li x9, 2415919056
flw f14, 14(x9)
csrrs x20, fflags, x0
srli x16, x13, 6
fence.i
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x17, x14
sll x14, x14, x18
mulw x20, x16, x14
csrrwi x19, dpc, 11
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 32
c.or x15, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
mulw x18, x16, x17
c.ebreak
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f15, 0.3125
csrrs x15, fflags, x0
fence.i
fmadd.d f15, f13, f13, f20, rdn
csrrs x18, fflags, x0
fcvt.wu.s x14, f19, rne
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.d f14, f17, f16
csrrs x20, fflags, x0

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