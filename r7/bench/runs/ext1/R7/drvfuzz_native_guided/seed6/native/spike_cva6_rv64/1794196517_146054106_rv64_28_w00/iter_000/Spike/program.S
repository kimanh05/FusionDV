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
li x13, 0xe0cbb167ac0da3fe
li x14, 0xa4f3d14f342688b6
li x15, 0xd3646424f59088e6
li x16, 0x4394b2a9f50a851d
li x17, 0x9f7fc1594c076cd7
li x18, 0xf5ed887427fcdbf2
li x19, 0xb0520cfb41c2232d
li x20, 0x1e654cbf78b4dd5c
li x8, 0x79b1c0e4604423a3
fmv.d.x f13, x8
li x8, 0x613e1222f496de2e
fmv.d.x f14, x8
li x8, 0x3dc0ee65dbc85a7
fmv.d.x f15, x8
li x8, 0xab5bcd91c463577a
fmv.d.x f16, x8
li x8, 0xc7774cdd7a6dae24
fmv.d.x f17, x8
li x8, 0xc93feb9ed296816e
fmv.d.x f18, x8
li x8, 0xbbe431f3bf90a78e
fmv.d.x f19, x8
li x8, 0x24ac73d57a6975a0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x617a91e399f4b62f
sd x10, 0(x9)
li x10, 0x6c41d5ca9da7c1df
sd x10, 8(x9)
li x10, 0x26000d89c467840d
sd x10, 16(x9)
li x10, 0x81169f274f37d1d8
sd x10, 24(x9)
li x10, 0xc2aef6ed882de4fc
sd x10, 32(x9)
li x10, 0xe2817b85f549a0cc
sd x10, 40(x9)
li x10, 0x9adb038b6e4a41f6
sd x10, 48(x9)
li x10, 0xda1b38a9c111324b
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
divuw x20, x19, x20
li x11, 2415919032
flw f13, 13(x11)
csrrs x18, fflags, x0
fcvtmod.w.d x19, f17, rtz
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
c.addiw x16, 29
fmaxm.d f17, f17, f18
csrrs x16, fflags, x0
fcvt.w.s x17, f19, rtz
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x20
fmadd.d f17, f13, f18, f18, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.d x13, f16, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.w x13, f16
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f19, f15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
rem x19, x19, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fmsub.d f13, f13, f18, f18, rtz
csrrs x19, fflags, x0
c.ebreak
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x13
csrrs x16, fflags, x0
c.or x15, x14
c.li x19, -16
fence.i
fence.i
li x2, 2415919041
c.ldsp x14, 0(sp)
slliw x14, x15, 11
div x16, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919072
c.ld x13, 0(x11)
fence.tso
c.or x13, x15
c.addi x14, -19
fmaxm.d f13, f14, f16
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x16, x19
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x16, x16, x17
c.and x13, x15
remw x18, x20, x15
flt.s x18, f15, f15
csrrs x17, fflags, x0
fsqrt.s f13, f17, dyn
csrrs x17, fflags, x0
fleq.d x15, f14, f20
csrrs x17, fflags, x0
fence.i
fence.i
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x12)
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f15, f13, f17
csrrs x15, fflags, x0
divuw x20, x15, x17
srai x20, x14, 17
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x17, x15, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 18
csrrs x17, fflags, x13
feq.d x18, f17, f17
csrrs x19, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 9(x9)
div x18, x17, x18
froundnx.s f20, f19, rmm
csrrs x14, fflags, x0
c.mv x14, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
c.slli x13, 39
li x2, 2415919063
c.swsp x18, 8(sp)
li x9, 2415919048
sd x18, 10(x9)
divu x13, x15, x15
fence.i
li x2, 2415919039
c.ldsp x13, 0(sp)
c.nop
li x18, 1 # SDModel boundary_value: integer boundary operand
c.slli x18, 39
fadd.s f18, f16, f16, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f20, f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f13, f18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
subw x15, x16, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
slt x14, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.d f17, f17, dyn
csrrs x16, fflags, x0
c.sub x15, x13
fence.i
li x19, 70
csrrw x19, fcsr, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x13, x19, x13
fmsub.d f15, f13, f13, f15, rdn
csrrs x20, fflags, x0
fmul.d f18, f18, f14, rup
csrrs x19, fflags, x0
mulhu x20, x20, x15
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 6(x9)
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x13, x14
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 8(x10)
remuw x15, x16, x17
fclass.d x16, f18
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fcvt.s.lu f20, x15, rdn
csrrs x19, fflags, x0
fminm.d f18, f15, f13
csrrs x20, fflags, x0
fmadd.s f18, f18, f18, f17, rup
csrrs x18, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 2(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup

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