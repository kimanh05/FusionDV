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
li x13, 0x57923e4ef4acccbe
li x14, 0x9cf0817b7c897a4c
li x15, 0xe3d2f175595b34d8
li x16, 0x1a7be1106c59b4f0
li x17, 0x9cd37432be7363c9
li x18, 0x1c50c031ceaa981b
li x19, 0xe22a0a37ac3cc81c
li x20, 0xe709320500b151c2
li x8, 0x9d33fa6631d84368
fmv.d.x f13, x8
li x8, 0x40a2d326031a3a9e
fmv.d.x f14, x8
li x8, 0x1fcb354599d46fa5
fmv.d.x f15, x8
li x8, 0x9fd42e5e775b2086
fmv.d.x f16, x8
li x8, 0x4521471898e054e6
fmv.d.x f17, x8
li x8, 0x347ea1748762775a
fmv.d.x f18, x8
li x8, 0xfc6f6b3d0d643fab
fmv.d.x f19, x8
li x8, 0xc0585b551683dc29
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x243a2933ff1cec36
sd x10, 0(x9)
li x10, 0xed81582c0918d1dc
sd x10, 8(x9)
li x10, 0x6dc527d204347fac
sd x10, 16(x9)
li x10, 0x5beb45bd54d6a4d4
sd x10, 24(x9)
li x10, 0x4ca7dc403b5d2726
sd x10, 32(x9)
li x10, 0xac414542527aca86
sd x10, 40(x9)
li x10, 0x329d9be0a69110f5
sd x10, 48(x9)
li x10, 0xcdaae40fe5bf4e2f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.w f20, x14
csrrs x16, fflags, x0
fence.i
srl x14, x18, x17
fminm.s f14, f15, f19
csrrs x14, fflags, x0
rem x18, x14, x13
fsgnjn.d f20, f13, f15
csrrs x20, fflags, x0
c.andi x13, -22
andi x15, x14, -213
c.or x14, x15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 14(x11)
csrrs x19, fflags, x0
fcvt.d.s f15, f17
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
or x13, x16, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x19, fflags, x0
fence io, i
fsqrt.d f13, f17, rmm
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
c.sub x14, x13
mulh x16, x19, x13
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 7(x11)
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x16, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x18, x16
fmax.d f16, f17, f16
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x20, fflags, x0
fcvt.l.s x18, f14, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
xori x17, x15, 1607
fence or, irw
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x13, 3
csrrw x13, frm, x13
fence.i
lui x17, 335872
srl x16, x14, x15
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x18, 17
fle.s x13, f15, f17
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x15, dyn
csrrs x16, fflags, x0
fmv.x.w x14, f13
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, rdn
csrrs x13, fflags, x0
flt.s x19, f19, f15
csrrs x14, fflags, x0
fence.i
fcvt.d.lu f14, x16, rne
csrrs x15, fflags, x0
fcvt.lu.s x14, f18, rup
csrrs x15, fflags, x0
srli x14, x20, 15
c.or x15, x13
li x2, 2415919064
c.lwsp x16, 0(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3778518049 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 696354870 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919044
lb x18, 12(x10)
fcvt.l.s x16, f20, rtz
csrrs x14, fflags, x0
fsgnjx.d f13, f16, f17
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f18, f15, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
sltu x15, x14, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x19, x13
c.li x14, 23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x20, f16, f16
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x19, x13
fence.i
fmv.w.x f14, x17
csrrs x13, fflags, x0
c.addw x15, x13
fence.i
fcvt.lu.s x15, f15, rtz
csrrs x18, fflags, x0
fsgnjx.d f14, f15, f15
csrrs x13, fflags, x0
feq.s x15, f17, f16
csrrs x13, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x17, x14, x16
fmax.s f20, f17, f13
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x14, x19
rem x15, x14, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
addw x19, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.wu f17, x13
csrrs x20, fflags, x0
mulhu x18, x13, x19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
c.or x13, x15
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
mulh x20, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence i, w
li x16, 5975406642402610984
csrrs x15, dpc, x16
srlw x13, x15, x16
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 13(x9)
csrrsi x15, dscratch1, 1
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, dyn
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x19, x15, x16
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner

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