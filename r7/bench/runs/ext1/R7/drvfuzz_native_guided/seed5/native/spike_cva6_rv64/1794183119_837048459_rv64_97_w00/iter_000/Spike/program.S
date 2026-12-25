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
li x13, 0x1955008aa7a96487
li x14, 0x9d28080ffc849ea7
li x15, 0xdc248c9fdc2722b2
li x16, 0xf56c0f0bdd9501a4
li x17, 0x8c3ed362615c84e0
li x18, 0x5f6f925b2baad638
li x19, 0x8c89d8ceb079e39d
li x20, 0x43c0b6c3a1f7b146
li x8, 0x3467bd2c16c59fb9
fmv.d.x f13, x8
li x8, 0xbdfb9d234ef31d9f
fmv.d.x f14, x8
li x8, 0xf0f0d28575440e27
fmv.d.x f15, x8
li x8, 0xb0e5a5b74292c92b
fmv.d.x f16, x8
li x8, 0xb4643b93733c332b
fmv.d.x f17, x8
li x8, 0x8548ada8bbf967ba
fmv.d.x f18, x8
li x8, 0xfb3e243d3a0b2ac8
fmv.d.x f19, x8
li x8, 0x8c1354af22a0237f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc5430880435102ed
sd x10, 0(x9)
li x10, 0x67cbc7527b893407
sd x10, 8(x9)
li x10, 0x626e19cc7d1774b2
sd x10, 16(x9)
li x10, 0x6cbf74f7473950b1
sd x10, 24(x9)
li x10, 0xdbbec45b9a570af0
sd x10, 32(x9)
li x10, 0x3ee0bc27378e2fc1
sd x10, 40(x9)
li x10, 0x23dedbdfdbad8103
sd x10, 48(x9)
li x10, 0x5d345b724b272f8c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919045
lh x20, 5(x10)
fcvt.l.d x17, f13, rmm
csrrs x14, fflags, x0
mulhu x18, x17, x13
fence.i
li x19, -6227231034678520772
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x16, dpc, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
sraiw x15, x16, 15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x14, x18
c.lui x14, 0x1d
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x14, x20, x20
fleq.s x13, f16, f13
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xor x20, x13, x16
c.nop
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x20, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x15, rmm
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, dyn
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xori x20, x17, 699
fence.i
fcvt.s.l f13, x20, dyn
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 558221910 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4278403030 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f19, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x14, x17
fround.d f13, f18, rtz
csrrs x17, fflags, x0
srl x19, x14, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x18, dyn
csrrs x16, fflags, x0
fence.i
li x8, 2415919051
c.sd x13, 16(x8)
fence ow, ior
fsgnjx.d f20, f19, f17
csrrs x13, fflags, x0
divuw x16, x19, x16
c.nop
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, rne
csrrs x17, fflags, x0
fmul.d f14, f14, f17, dyn
csrrs x20, fflags, x0
c.lui x18, 0x1c
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.s f18, f17, f18
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, dyn
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.s f16, f18, f18, f14, dyn
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, 10
li x15, -84102179346762356
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x15, mtval2, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x13, x16, x19
fminm.d f18, f13, f17
csrrs x18, fflags, x0
li x8, 2415919052
fsw f17, 11(x8)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f19, f15, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x20, fcsr, 31
c.li x19, 0
li x10, 2415919059
c.sd x14, 16(x10)
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, dyn
csrrs x18, fflags, x0
li x19, 6171125293806419749
csrrs x19, cycle, x19
fence.i
c.xor x14, x15
flt.s x15, f16, f16
csrrs x20, fflags, x0
fence.i
divw x19, x19, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x20, x18
fcvt.d.l f14, x19, rup
csrrs x14, fflags, x0
c.addi x14, -3
fmsub.s f13, f20, f16, f19, dyn
csrrs x18, fflags, x0
mul x14, x13, x19
li x9, 2415919041
lb x17, 11(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 12(x11)
fltq.d x19, f17, f16
csrrs x17, fflags, x0
add x17, x15, x19
fltq.d x14, f16, f19
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x15, x14
c.addiw x16, -30
and x20, x19, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x17, x18, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrci x17, dcsr, 7
c.addi x15, 27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addiw x16, 10
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x15, 11
c.addiw x14, -8
c.addi x17, 10
fmsub.s f18, f20, f17, f18, dyn
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x17, x18, x13
fadd.d f14, f14, f15, rtz
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup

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