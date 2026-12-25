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
li x13, 0x8e9a8a9bdc2ed0
li x14, 0x6fe0deee9722ffbe
li x15, 0x522d8454972b511a
li x16, 0xb8c421daec5a405e
li x17, 0x60aa37452ba67f0a
li x18, 0x3e96f241c3ccef40
li x19, 0x8f383272cbe27a3e
li x20, 0x6322178f81ef1995
li x8, 0x181c7303cefada31
fmv.d.x f13, x8
li x8, 0xd1fb8c828d92fb28
fmv.d.x f14, x8
li x8, 0xaa0f81bf01dff4c1
fmv.d.x f15, x8
li x8, 0x850a2cf4efa8fbb6
fmv.d.x f16, x8
li x8, 0xf640899c9534b360
fmv.d.x f17, x8
li x8, 0x24c20abdd4482901
fmv.d.x f18, x8
li x8, 0x89f4a66983cebc4a
fmv.d.x f19, x8
li x8, 0xe3551d8f72ff147e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xce84d666a4e128f5
sd x10, 0(x9)
li x10, 0xcabca6b4e9b553a3
sd x10, 8(x9)
li x10, 0xf3eeaf4ee5df24ec
sd x10, 16(x9)
li x10, 0xc780150f2e2c0bcf
sd x10, 24(x9)
li x10, 0xc3d28f9780a17713
sd x10, 32(x9)
li x10, 0xfeb93d8a6d7d74ba
sd x10, 40(x9)
li x10, 0x4683ca8a777a2379
sd x10, 48(x9)
li x10, 0xa1f6a7bda82abef5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, dyn
csrrs x14, fflags, x0
li x9, 2415919047
fsw f19, 12(x9)
csrrs x17, fflags, x0
andi x14, x17, -889
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, rdn
csrrs x20, fflags, x0
fcvt.d.wu f20, x18
csrrs x15, fflags, x0
divuw x17, x20, x13
fence iow, o
fsgnj.s f18, f20, f13
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919038
fsw f13, 2(x9)
csrrs x14, fflags, x0
fle.d x14, f20, f14
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, rup
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x20, x14
remuw x15, x16, x15
li x18, 4
csrrs x15, frm, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x14
fence.i
mulw x17, x15, x13
csrrsi x15, mscratch, 18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 8(sp)
li x2, 2415919033
c.sdsp x15, 16(sp)
fmaxm.d f15, f18, f15
csrrs x19, fflags, x0
fcvt.w.d x18, f13, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.slli x17, 16
fence.i
fence.i
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x18, x18, x18
c.addw x13, x13
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 16(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919045
c.ld x15, 16(x12)
fnmadd.s f14, f17, f14, f16, dyn
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x18, x18
mulhsu x13, x15, x20
fsgnjx.s f18, f15, f15
csrrs x14, fflags, x0
fence or, i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.subw x13, x13
csrrwi x16, instret, 21
fcvt.s.lu f19, x19, dyn
csrrs x19, fflags, x0
fltq.s x13, f18, f20
csrrs x17, fflags, x0
fcvtmod.w.d x16, f20, rtz
csrrs x19, fflags, x0
fcvt.d.s f15, f14
csrrs x18, fflags, x0
xor x13, x14, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x15, x13, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x13, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.s f14, f19
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x17, -19
fcvt.w.s x15, f17, rmm
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x16, x16
mulhu x17, x15, x14
c.nop
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x18, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x18, x15, 657
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, -3
subw x15, x13, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.s f16, f16, f17
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7325836641534449032 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 5902854575416151184 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
rem x14, x13, x18
fclass.d x15, f16
csrrs x13, fflags, x0
and x17, x18, x18
fsgnj.d f16, f13, f20
csrrs x15, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 6(x10)
fcvt.wu.d x20, f18, dyn
csrrs x18, fflags, x0
fle.s x14, f20, f19
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x18, x18
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 8(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fence.i
fnmsub.s f16, f13, f13, f13, rtz
csrrs x17, fflags, x0
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
c.add x20, x20
c.ebreak
csrrsi x19, instret, 12
c.sub x13, x14
li x18, -9223372036854775807
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x16, mcause, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 26
fence.i
fleq.s x16, f13, f20
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x20
c.li x13, -3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.d f17, f20, f17, rdn
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
subw x14, x17, x19
fence.i
fmin.s f15, f16, f15
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x19
csrrs x16, fflags, x0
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