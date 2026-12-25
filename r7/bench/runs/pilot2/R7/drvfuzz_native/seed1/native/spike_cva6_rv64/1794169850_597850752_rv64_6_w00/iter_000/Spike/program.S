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
li x13, 0x2e202571a474f63a
li x14, 0x3dc614a0118aaa52
li x15, 0xe5dc55913e1cdec9
li x16, 0xeacc72dfc1c2c342
li x17, 0x8f92413b18fe82cd
li x18, 0x1b086181c79275b6
li x19, 0xddd7627c23788ba2
li x20, 0x91153d7095dcba5f
li x8, 0x208653075fa8c52e
fmv.d.x f13, x8
li x8, 0xa02ad44ac63dad74
fmv.d.x f14, x8
li x8, 0x4ad5724e61d76e55
fmv.d.x f15, x8
li x8, 0xca4f174f34cd6e8b
fmv.d.x f16, x8
li x8, 0x65a51e0aef391fb
fmv.d.x f17, x8
li x8, 0xd91a03cce43a9b2d
fmv.d.x f18, x8
li x8, 0x37afe8935ccd4d85
fmv.d.x f19, x8
li x8, 0xc769c927ace46abc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x71f24ff6169ddb47
sd x10, 0(x9)
li x10, 0x6ea3d9e2568da47a
sd x10, 8(x9)
li x10, 0xfd6a310416d3b23c
sd x10, 16(x9)
li x10, 0xe5d73f78c0f07c7f
sd x10, 24(x9)
li x10, 0x603ffe4dbe5ff3e4
sd x10, 32(x9)
li x10, 0xfa71390e57545ca
sd x10, 40(x9)
li x10, 0x2b7e192986ac79b2
sd x10, 48(x9)
li x10, 0xeca17d28ba0d2147
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
xor x17, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
froundnx.d f18, f14, dyn
csrrs x14, fflags, x0
li x8, 2415919058
sb x15, 4(x8)
fence.i
remuw x15, x19, x16
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
subw x20, x16, x15
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x15, x20
fmul.s f17, f13, f18, dyn
csrrs x15, fflags, x0
li x10, 2415919067
fld f18, 7(x10)
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 0(x8)
csrrs x18, fflags, x0
fence or, iorw
c.srai x15, 30
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f20, f15, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f17, f15, f15
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x14
csrrs x18, fflags, x0
mulh x20, x13, x19
c.nop
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 12(x10)
add x19, x17, x19
remu x16, x16, x15
fmul.d f15, f16, f18, dyn
csrrs x17, fflags, x0
fmv.w.x f14, x15
csrrs x16, fflags, x0
fmaxm.d f17, f17, f15
csrrs x19, fflags, x0
c.ebreak
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
mul x15, x13, x16
fmul.d f13, f13, f17, rtz
csrrs x16, fflags, x0
mulhsu x18, x16, x15
fmin.s f16, f15, f13
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x18, x14, x17
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 5(x8)
csrrs x15, fflags, x0
fence.i
fcvt.wu.s x14, f20, dyn
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
fli.d f20, 2.0
csrrs x19, fflags, x0
li x9, 2415919039
c.lw x14, 8(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x14, time, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x19, x13, x18
fence.i
addiw x20, x20, 1355
fdiv.s f13, f16, f15, rtz
csrrs x20, fflags, x0
feq.s x14, f20, f16
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x18, f16, f18
csrrs x19, fflags, x0
fmin.s f19, f13, f17
csrrs x15, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 14(x10)
fsub.d f17, f18, f15, rne
csrrs x18, fflags, x0
fsgnjx.d f15, f16, f16
csrrs x18, fflags, x0
fence.i
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x19, x15
fsgnjn.d f17, f17, f15
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033
lw x15, 12(x10)
fcvt.lu.d x19, f15, rup
csrrs x20, fflags, x0
fence.i
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 1(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 51
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x17, x19
fence.i
mul x20, x19, x16
c.sub x14, x15
sraiw x17, x14, 11
fle.s x17, f19, f15
csrrs x20, fflags, x0
fmv.x.w x13, f19
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x18, 18
srai x13, x18, 18
froundnx.d f20, f18, rne
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srai x13, x17, 50
li x16, -3010380417706699207
csrrs x16, mtval2, x16
fence.i
remu x17, x20, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x9)
fli.s f14, nan
csrrs x16, fflags, x0
fcvt.d.w f17, x16
csrrs x18, fflags, x0
li x10, 2415919050
lhu x19, 8(x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, -12
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x14, x13, x13
li x11, 2415919038
lh x13, 10(x11)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x8)
c.lui x18, 0xffff8
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x19, x20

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