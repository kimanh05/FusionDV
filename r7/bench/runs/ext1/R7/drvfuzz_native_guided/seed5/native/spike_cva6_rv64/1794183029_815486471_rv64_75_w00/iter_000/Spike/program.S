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
li x13, 0xe407455daec25d83
li x14, 0x91dfdecaa7179a26
li x15, 0x9fd3e5b68d95f5f7
li x16, 0x513e9d828942a269
li x17, 0x27d9ee9b1fa5535d
li x18, 0x3de8eaa0a737e36c
li x19, 0x4e92ed716e1a8786
li x20, 0x5fd57965add5f1e0
li x8, 0x3957bcaa69b160c4
fmv.d.x f13, x8
li x8, 0x3705aed6eff52054
fmv.d.x f14, x8
li x8, 0xfef713032b03838f
fmv.d.x f15, x8
li x8, 0x34339b34ef5a547e
fmv.d.x f16, x8
li x8, 0x8b39b7f3b5fb04f4
fmv.d.x f17, x8
li x8, 0x51452a9f930661f8
fmv.d.x f18, x8
li x8, 0x31876f96ee0c4bd5
fmv.d.x f19, x8
li x8, 0xb457a0c77837d8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9d38bccc81e3fb84
sd x10, 0(x9)
li x10, 0x8bd74846e47a364b
sd x10, 8(x9)
li x10, 0xb14e1bba0cbb7371
sd x10, 16(x9)
li x10, 0x177d9063f0b43e64
sd x10, 24(x9)
li x10, 0x59850447c76c2f35
sd x10, 32(x9)
li x10, 0xce506fa5a5a3de26
sd x10, 40(x9)
li x10, 0x50587e601793b762
sd x10, 48(x9)
li x10, 0xcf393d9f32803694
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
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 8(x8)
fnmadd.s f20, f19, f19, f16, rmm
csrrs x19, fflags, x0
fclass.s x13, f13
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 39
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x19, x17, -309
c.and x13, x13
fclass.s x17, f18
csrrs x18, fflags, x0
fcvt.s.wu f18, x20, rne
csrrs x18, fflags, x0
c.slli x16, 58
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 12(x8)
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x20, x17
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 6(x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addi x16, 4
fmsub.s f17, f14, f13, f19, rmm
csrrs x19, fflags, x0
flt.s x20, f15, f19
csrrs x14, fflags, x0
fmv.d.x f18, x17
csrrs x15, fflags, x0
fsqrt.s f20, f15, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x13, 3
li x2, 2415919054
c.ldsp x13, 8(sp)
fleq.d x18, f15, f16
csrrs x19, fflags, x0
xori x19, x16, 460
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 1(x12)
li x16, 1074341532
csrrw x14, dcsr, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f14, f19, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919050
c.lw x14, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 7909436077212026197
csrrw x19, instret, x16
fdiv.d f16, f17, f19, rne
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x14, dyn
csrrs x20, fflags, x0
li x13, -3629121616013341985
csrrc x14, dscratch1, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fcvt.lu.s x15, f15, rne
csrrs x17, fflags, x0
fcvt.wu.d x17, f19, rup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x14, 2
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x20, x16, x20
c.lui x18, 0xd
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 11(x12)
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x18, x20, x18
fmin.d f18, f14, f19
csrrs x19, fflags, x0
li x18, 5592674734666661665
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x17, mtval2, x18
fminm.d f13, f20, f14
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x15
divuw x20, x16, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x20
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x20, x16, x17
mulhu x16, x13, x20
fcvt.s.w f15, x16, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
slli x18, x16, 18
fnmsub.d f16, f18, f16, f16, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f15, f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x9)
fmv.d.x f19, x18
csrrs x20, fflags, x0
remw x14, x18, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x17, x13
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 14(x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x20, x13
li x15, -2771151152011532564
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrw x14, dscratch0, x15
fence.i
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f19, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.li x15, -24
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x18, x14
li x12, 2415919063
fsd f18, 11(x12)
csrrs x17, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 1(x8)
csrrwi x15, mcause, 8
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x16, x16
csrrci x16, dpc, 3
c.nop
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 11(x11)
fence.i
c.slli x14, 5
froundnx.d f17, f19, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -27
fence.i
lui x19, 282624
fsgnjn.s f20, f17, f16
csrrs x17, fflags, x0
li x11, 2415919063
c.lw x14, 0(x11)
li x12, 2415919063
lhu x18, 15(x12)
mulw x14, x17, x18
li x11, 2415919055
lw x18, 3(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup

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