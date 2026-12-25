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
li x13, 0x580df46a7d9d31e4
li x14, 0xfa149eea0c1359bd
li x15, 0x336967a9b10564a
li x16, 0x85fd181e3fc2f2b
li x17, 0x366dd04c9eeb9f47
li x18, 0x5205be673d19f041
li x19, 0xcb208bff482737e3
li x20, 0x85f05c10a3b01808
li x8, 0x2c036b22970dfdee
fmv.d.x f13, x8
li x8, 0x9e12a9f39bfa01f0
fmv.d.x f14, x8
li x8, 0x9e8466ca77727baa
fmv.d.x f15, x8
li x8, 0x43e938372cc0b255
fmv.d.x f16, x8
li x8, 0xb01ea6a3f694e8d3
fmv.d.x f17, x8
li x8, 0x919d07365bd465
fmv.d.x f18, x8
li x8, 0x7f9f5401e3f7321c
fmv.d.x f19, x8
li x8, 0x3ff304ac553715a0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x729a613c7bac8d98
sd x10, 0(x9)
li x10, 0xbcbe5a71b9ca7964
sd x10, 8(x9)
li x10, 0x3b8b539fdb6f7ab0
sd x10, 16(x9)
li x10, 0x1aea44d361f05c46
sd x10, 24(x9)
li x10, 0xf3e7dc6024285c8
sd x10, 32(x9)
li x10, 0xe28e8ec7a8657bb4
sd x10, 40(x9)
li x10, 0x2e7e56b111f8036f
sd x10, 48(x9)
li x10, 0x81dcd4fb28f4b4f0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x17, x19, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x13, x14, x19
sllw x18, x20, x13
ori x15, x13, 1085
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 6139467944896518165 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4206169404640104970 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence rw, iorw
li x12, 2415919071
c.ld x14, 8(x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x19, x14
fence.i
fence.i
mulw x17, x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 655506569 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 602922530 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f15, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.s f20, f18, f19, f14, dyn
csrrs x13, fflags, x0
c.andi x14, 11
and x18, x20, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x20, x14
srlw x19, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x17, fflags, 26
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x18
csrrs x13, fflags, x0
fmin.s f13, f18, f16
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x20, x20, x16
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 12(sp)
fadd.d f15, f13, f18, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srai x15, x20, 51
remu x14, x18, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 62
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f16, f17, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.d f16, f13, f19, dyn
csrrs x14, fflags, x0
fence.i
fmaxm.d f19, f17, f17
csrrs x14, fflags, x0
c.xor x14, x14
fcvt.d.w f19, x13
csrrs x16, fflags, x0
csrrwi x16, frm, 25
flt.s x17, f18, f19
csrrs x19, fflags, x0
li x10, 2415919045
lh x16, 11(x10)
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 16(x12)
csrrs x19, fflags, x0
c.ebreak
addi x15, x14, -298
fcvt.wu.s x15, f15, rup
csrrs x19, fflags, x0
add x18, x14, x16
fmadd.s f20, f17, f13, f20, rup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slti x13, x15, 475
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x15, x20
fence.i
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 15(x12)
fence.i
fcvt.l.s x14, f18, rmm
csrrs x16, fflags, x0
fcvt.s.l f13, x19, dyn
csrrs x20, fflags, x0
li x11, 2415919064
c.sw x13, 0(x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
slt x18, x13, x19
fmul.d f17, f14, f16, dyn
csrrs x17, fflags, x0
fltq.d x18, f16, f17
csrrs x15, fflags, x0
li x11, 2415919071
sh x13, 3(x11)
li x9, 2415919041
c.sw x14, 8(x9)
c.addi16sp sp, 16
fmin.d f18, f13, f16
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x13, x20
c.addiw x16, -16
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x19, x16
c.addw x13, x13
fcvt.wu.d x16, f17, rne
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, dyn
csrrs x17, fflags, x0
fmax.s f17, f20, f20
csrrs x20, fflags, x0
fmv.x.d x19, f17
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032
c.ld x15, 0(x9)
li x10, 2415919046
c.sw x14, 12(x10)
froundnx.d f14, f14, rdn
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x14, 335
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x15
c.slli x19, 15
divu x18, x17, x15
fround.s f19, f18, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f17, f15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addiw x15, -14
or x14, x20, x17
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x13, x17, x15
c.nop
fence.i
fmax.d f16, f19, f18
csrrs x13, fflags, x0
c.add x16, x19
feq.s x13, f13, f18
csrrs x20, fflags, x0
fence.i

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