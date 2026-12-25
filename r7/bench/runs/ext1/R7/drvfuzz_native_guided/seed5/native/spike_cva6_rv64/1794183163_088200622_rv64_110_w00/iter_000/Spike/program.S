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
li x13, 0x421a999074441c3e
li x14, 0x2ccec32378f1082a
li x15, 0xef3544db42ece023
li x16, 0x6cbd05c56264cdd6
li x17, 0x17d5ea9ffad2f3ce
li x18, 0xab6e89019f057aa0
li x19, 0xd2e387b978106eef
li x20, 0x4dff904b07c050a4
li x8, 0x76a849e4cbd63a5b
fmv.d.x f13, x8
li x8, 0xefb8ea277f1c8e9c
fmv.d.x f14, x8
li x8, 0x34638853a46d25cd
fmv.d.x f15, x8
li x8, 0x251ca386187557d0
fmv.d.x f16, x8
li x8, 0x7a4923fce42ca3f3
fmv.d.x f17, x8
li x8, 0xcee619f3b6105db2
fmv.d.x f18, x8
li x8, 0x78ab7e618dff3147
fmv.d.x f19, x8
li x8, 0x55938153e78b7500
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xae16aec82387c995
sd x10, 0(x9)
li x10, 0xcca84374ed6ffb27
sd x10, 8(x9)
li x10, 0x6f25d14c2b089f0c
sd x10, 16(x9)
li x10, 0x4d68c5ff0cea152f
sd x10, 24(x9)
li x10, 0xade19d19bdbbb574
sd x10, 32(x9)
li x10, 0xe98f1dae7e6f7d48
sd x10, 40(x9)
li x10, 0x6fa26c146fc82def
sd x10, 48(x9)
li x10, 0xe08b0fc048cd2be0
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
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 8(sp)
lui x13, 724992
c.li x14, 1
c.xor x15, x15
fmax.d f14, f15, f13
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x19, x15
fnmsub.d f19, f15, f18, f19, rdn
csrrs x18, fflags, x0
c.nop
fclass.d x19, f13
csrrs x14, fflags, x0
addi x16, x19, 158
fltq.d x14, f18, f19
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x19, x20, x20
fmadd.d f20, f20, f20, f15, dyn
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x19, x14
csrrsi x14, dscratch0, 7
fence.i
fence iw, r
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 42
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3143074254 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3015841201 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f14, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.d f13, f15, rup
csrrs x17, fflags, x0
fminm.s f20, f19, f17
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x14, 1044
fadd.d f18, f14, f14, rmm
csrrs x17, fflags, x0
fround.d f14, f17, dyn
csrrs x17, fflags, x0
fence.i
fence.i
c.sub x15, x14
fmadd.s f18, f13, f17, f18, rne
csrrs x16, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 7(x9)
csrrs x18, fflags, x0
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -2591162546789149053 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.wu f13, x15
csrrs x16, fflags, x0
remuw x15, x16, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
and x14, x13, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3284913549 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1362861303 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f18, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.s f19, f16, f15
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.w.x f16, x13
csrrs x20, fflags, x0
fli.s f15, 0x1.0p-8
csrrs x14, fflags, x0
fround.s f14, f16, dyn
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x13, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x15, x20
fmv.x.d x14, f14
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f20, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, rup
csrrs x14, fflags, x0
fmin.s f16, f16, f19
csrrs x15, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.s f16, f16, f19, rne
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.d f13, f20, rup
csrrs x14, fflags, x0
fence.i
addiw x20, x18, -1599
fcvt.s.w f19, x16, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x17, x19, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x13, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 15
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x10)
li x8, 2415919062
lwu x19, 4(x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x14, x20, 7
c.addw x15, x14
c.and x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 8
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x19, x15, x15
csrrci x15, fcsr, 21
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x20
mulw x17, x16, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x13, dyn
csrrs x18, fflags, x0
fence.i
c.ebreak
remuw x13, x16, x15
divw x20, x19, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 45
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3044306870382528311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 6408429129108659384 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f18, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x16, x19, 1972
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919054
fld f13, 3(x10)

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