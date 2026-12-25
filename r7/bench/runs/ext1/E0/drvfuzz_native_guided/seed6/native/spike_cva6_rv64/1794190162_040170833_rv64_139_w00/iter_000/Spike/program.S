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
li x13, 0x52b025ae5342926e
li x14, 0x4147fd82dfb354c6
li x15, 0x2f83bda3ef4005b5
li x16, 0x7b8aa18e22c3053c
li x17, 0xddb8d6851a3356d8
li x18, 0xfa40c8346e61f5fa
li x19, 0x42a8c8d760945073
li x20, 0x6fd69805c68407a5
li x8, 0xffa25e9eb1580f02
fmv.d.x f13, x8
li x8, 0x83677833bf793c9f
fmv.d.x f14, x8
li x8, 0x8e5af2854fdac421
fmv.d.x f15, x8
li x8, 0xa0d6a1d10d9aafbc
fmv.d.x f16, x8
li x8, 0x4557291d7be56d8a
fmv.d.x f17, x8
li x8, 0xd7dc32142bf0125b
fmv.d.x f18, x8
li x8, 0x76e03071d5f2d691
fmv.d.x f19, x8
li x8, 0x414dd18c839ac9f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x46f9175827e1db6a
sd x10, 0(x9)
li x10, 0xff1fc26289ca913a
sd x10, 8(x9)
li x10, 0xb374884df457cb41
sd x10, 16(x9)
li x10, 0x4b6578a926bb8a55
sd x10, 24(x9)
li x10, 0x158857053161a670
sd x10, 32(x9)
li x10, 0xd10a02581829de3
sd x10, 40(x9)
li x10, 0x5c940be298ea7f90
sd x10, 48(x9)
li x10, 0xbac07f20ef7c6cb1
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
fcvt.d.wu f19, x20
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
fltq.d x18, f18, f18
csrrs x13, fflags, x0
addi x14, x18, -1840
fence.i
c.add x20, x17
fmaxm.s f19, f20, f14
csrrs x13, fflags, x0
fcvt.s.d f20, f13, rtz
csrrs x17, fflags, x0
fence.i
c.or x14, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x13, x14
li x19, 3
csrrc x16, frm, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.add x19, x20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x18, x17
slliw x20, x17, 13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x18, x18, x14
flt.s x20, f16, f16
csrrs x18, fflags, x0
li x11, 2415919066
sb x20, 3(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f19, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x17, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -2537872266712128748 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8753437553854124550 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f17, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f13, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.d x19, f14, f17
csrrs x20, fflags, x0
li x11, 2415919057
sb x18, 4(x11)
li x9, 2415919054
c.ld x14, 8(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
div x14, x20, x16
mulhsu x17, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x15
csrrs x14, fflags, x0
fsgnjx.d f14, f13, f13
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919052
fsd f13, 9(x8)
csrrs x15, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsgnjn.s f20, f13, f15
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.w.x f14, x13
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x20, x17
li x11, 2415919057
ld x14, 7(x11)
fence.i
li x9, 2415919066
lhu x19, 12(x9)
fence.i
csrrci x13, dcsr, 22
fmax.d f19, f15, f16
csrrs x19, fflags, x0
csrrwi x20, cycle, 18
li x14, -1 # SDModel boundary_value: integer boundary operand
ori x13, x14, -933
li x9, 2415919059
c.sw x13, 4(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
fleq.s x20, f16, f15
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
addi x16, x18, -1185
li x9, 2415919041
c.lw x14, 16(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f14, f13, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919044
c.sd x14, 0(x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 3
li x14, 1 # SDModel boundary_value: integer boundary operand
mulw x19, x14, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x17, x18, x17
c.srai x13, 14
fsgnjn.s f15, f19, f20
csrrs x19, fflags, x0
csrrwi x16, dpc, 26
feq.s x13, f18, f15
csrrs x13, fflags, x0
fli.s f14, 1.5
csrrs x15, fflags, x0
fmadd.s f19, f18, f18, f16, dyn
csrrs x13, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x18
fmadd.s f19, f15, f18, f18, rtz
csrrs x17, fflags, x0
fence.i
fmaxm.s f20, f20, f16
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x17, x19, 528
fcvt.l.s x16, f17, rne
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x19, -935
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
froundnx.d f15, f19, rtz
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x15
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