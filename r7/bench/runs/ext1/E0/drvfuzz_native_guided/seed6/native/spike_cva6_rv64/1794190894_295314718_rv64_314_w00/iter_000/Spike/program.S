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
li x13, 0xe95fa48b906ebb3b
li x14, 0x38fe52c2724cf339
li x15, 0xe4bf7c60defe2d16
li x16, 0x9a77cba4b4765b9a
li x17, 0x14cef9ce198caae0
li x18, 0x76700c6f1c57d4af
li x19, 0xb66e260bf3208286
li x20, 0x9f154b7b0ed2427d
li x8, 0x6f7b3ccb3cc718f4
fmv.d.x f13, x8
li x8, 0x1e72036b0c0c5c1b
fmv.d.x f14, x8
li x8, 0xc43885040402792c
fmv.d.x f15, x8
li x8, 0xae312d1b8560e700
fmv.d.x f16, x8
li x8, 0x6be3b7b4949e4d83
fmv.d.x f17, x8
li x8, 0x121f0dea7a55ea4f
fmv.d.x f18, x8
li x8, 0xc02f46a57b24a591
fmv.d.x f19, x8
li x8, 0xf82593a6ea651982
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1bd10189f1435a9f
sd x10, 0(x9)
li x10, 0x9492b34f16c16681
sd x10, 8(x9)
li x10, 0x1f056dad4b2679ee
sd x10, 16(x9)
li x10, 0x9ce9c5f897e26790
sd x10, 24(x9)
li x10, 0x9143a1eb9e31b0c5
sd x10, 32(x9)
li x10, 0x6da08ade05f45f54
sd x10, 40(x9)
li x10, 0x955a9d162e8ff210
sd x10, 48(x9)
li x10, 0xa1c268c422906116
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x10, 2415919039
lw x18, 6(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x13, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.s x18, f16, f20
csrrs x13, fflags, x0
li x17, 1124806464
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x19, dcsr, x17
fltq.d x13, f17, f20
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fsub.d f14, f16, f18, rtz
csrrs x17, fflags, x0
fcvt.wu.d x19, f13, dyn
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x16
fli.d f20, 1.0
csrrs x16, fflags, x0
mulhsu x20, x13, x15
csrrci x18, time, 12
fence.i
mul x13, x20, x18
fence or, irw
fence.i
c.li x16, -32
fsqrt.s f15, f16, dyn
csrrs x15, fflags, x0
li x9, 2415919067
sb x20, 3(x9)
fsqrt.d f15, f16, dyn
csrrs x17, fflags, x0
fence.i
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 11(x10)
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x17, x13, x18
fcvtmod.w.d x19, f20, rtz
csrrs x16, fflags, x0
sltu x13, x14, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
add x19, x15, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divuw x17, x13, x13
c.ebreak
c.srli x14, 63
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 27
fminm.d f20, f14, f17
csrrs x20, fflags, x0
mulhu x15, x13, x16
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
mul x16, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fmv.w.x f18, x19
csrrs x20, fflags, x0
fence.i
fltq.d x20, f14, f19
csrrs x14, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 7(x9)
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x18, x16, x15
remuw x18, x19, x19
c.addw x13, x15
fclass.d x15, f17
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x19, x16
froundnx.s f13, f15, dyn
csrrs x17, fflags, x0
fsgnjx.s f19, f17, f14
csrrs x16, fflags, x0
li x11, 2415919042
lb x15, 8(x11)
fmadd.s f13, f16, f16, f15, rup
csrrs x13, fflags, x0
li x2, 2415919041
c.lwsp x18, 4(sp)
mul x14, x19, x14
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 4(x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fdiv.d f15, f15, f15, rup
csrrs x19, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 13(x8)
csrrs x17, fflags, x0
csrrci x20, fcsr, 15
fence.i
c.and x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
rem x16, x14, x17
li x20, 8317844393712910095
csrrw x16, time, x20
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x20, rne
csrrs x18, fflags, x0
c.add x13, x19
fdiv.d f18, f15, f18, dyn
csrrs x13, fflags, x0
fnmadd.s f19, f16, f17, f13, rup
csrrs x18, fflags, x0
feq.s x16, f15, f13
csrrs x14, fflags, x0
fmsub.d f15, f15, f18, f19, rtz
csrrs x19, fflags, x0
li x10, 2415919032
sw x14, 16(x10)
li x11, 2415919049
c.lw x15, 0(x11)
fence.i
fmin.s f15, f16, f19
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -6982333824061336910 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2312830156209646720 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sraw x20, x13, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
slliw x14, x19, 26
divw x20, x18, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x12, 2415919041
lwu x15, 12(x12)
fcvt.s.wu f13, x17, dyn
csrrs x16, fflags, x0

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