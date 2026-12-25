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
li x13, 0xa98fe15e86ccbc32
li x14, 0xeefb8a5a60734a3e
li x15, 0xfd7c61fc64c44a8a
li x16, 0x9679e9075a344419
li x17, 0xc76b0a9e101a7b93
li x18, 0xa9c846ff6f78a85e
li x19, 0xd1b7299b133712bf
li x20, 0x98cfec74f968cb14
li x8, 0xfba3d51838b02605
fmv.d.x f13, x8
li x8, 0x3e49ca1581e4a1a1
fmv.d.x f14, x8
li x8, 0xecb16a4c4ac0fd5a
fmv.d.x f15, x8
li x8, 0xbcace9573bdc8878
fmv.d.x f16, x8
li x8, 0x6a73fce4c080e9f9
fmv.d.x f17, x8
li x8, 0x95942bdeb1c54fd0
fmv.d.x f18, x8
li x8, 0x7495df03d021d22e
fmv.d.x f19, x8
li x8, 0xb26f814cbf4db012
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8a729e5d025c311f
sd x10, 0(x9)
li x10, 0x5d155a85fb2e8ed5
sd x10, 8(x9)
li x10, 0xfb02a8026ee14bf5
sd x10, 16(x9)
li x10, 0x8c2813a9fa406c33
sd x10, 24(x9)
li x10, 0x387d4d1e622c2b33
sd x10, 32(x9)
li x10, 0x5ee037d314d49bd4
sd x10, 40(x9)
li x10, 0x5a55c15aeaf75509
sd x10, 48(x9)
li x10, 0xed8eefb2b46e8126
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
fmax.s f17, f18, f17
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x17
c.sub x14, x14
fcvt.s.lu f19, x19, rdn
csrrs x15, fflags, x0
c.andi x15, 10
divuw x17, x13, x19
fcvt.l.d x15, f18, dyn
csrrs x18, fflags, x0
c.li x20, -10
fmaxm.d f14, f20, f18
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 13(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence iow, io
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
sraiw x17, x17, 4
c.ebreak
c.and x14, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x15, rtz
csrrs x16, fflags, x0
fmsub.s f15, f20, f20, f16, dyn
csrrs x19, fflags, x0
fcvt.d.s f14, f19
csrrs x15, fflags, x0
li x8, 2415919049
lh x13, 13(x8)
sraw x20, x18, x20
li x10, 2415919049
fld f19, 10(x10)
csrrs x18, fflags, x0
fminm.s f17, f14, f19
csrrs x17, fflags, x0
li x2, 2415919033
c.lwsp x16, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.add x17, x13
fsgnjn.d f13, f13, f13
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 16(x11)
fence.i
remuw x17, x20, x14
fmadd.s f19, f13, f15, f13, rne
csrrs x13, fflags, x0
fence.i
li x8, 2415919034
c.sw x14, 0(x8)
csrrsi x18, fcsr, 3
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x20, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x13, x14
fclass.s x18, f16
csrrs x16, fflags, x0
c.li x20, -20
fleq.d x14, f16, f20
csrrs x17, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x9)
fence.i
fadd.d f20, f18, f15, rne
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
c.ebreak
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 6(x8)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x16, -22
li x16, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x16, x16
fmsub.d f13, f20, f13, f19, rdn
csrrs x13, fflags, x0
fmv.w.x f18, x15
csrrs x17, fflags, x0
feq.d x20, f19, f20
csrrs x16, fflags, x0
li x2, 2415919068
c.lwsp x18, 12(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.d x17, f13, f19
csrrs x13, fflags, x0
li x14, -2471341438189204058
csrrc x14, dscratch0, x14
c.addi16sp sp, 16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x17
mulw x17, x15, x14
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 17
div x14, x18, x20
mul x13, x17, x15
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 8(sp)
mulhu x18, x13, x17
csrrsi x18, frm, 28
fmadd.d f15, f15, f15, f14, rtz
csrrs x14, fflags, x0
fleq.s x13, f19, f14
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f14, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f14, 3.0
csrrs x19, fflags, x0
c.addiw x15, 22
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmsub.s f19, f19, f20, f15, rup
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
and x19, x16, x19
fence.i
froundnx.s f16, f14, rdn
csrrs x19, fflags, x0
li x9, 2415919064
fsd f16, 2(x9)
csrrs x17, fflags, x0
fence.i
lui x16, 966656
sltu x19, x18, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x14, x14, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x19, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.d f16, f19, dyn
csrrs x20, fflags, x0
csrrsi x13, mcause, 10
fmax.s f20, f13, f18
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x19, x15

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