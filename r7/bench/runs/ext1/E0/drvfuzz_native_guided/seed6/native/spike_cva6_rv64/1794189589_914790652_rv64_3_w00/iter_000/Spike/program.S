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
li x13, 0xaa6a717a157ed85c
li x14, 0xe0d55b2c1a325664
li x15, 0x84f4804dabfa214c
li x16, 0x4b60cfbb85106f5
li x17, 0x99c11c4639d70276
li x18, 0x4feef9e19ea5d35d
li x19, 0x16fe51b933eaf019
li x20, 0x90d041467bbd532c
li x8, 0xfc5a740ce1ae8fd2
fmv.d.x f13, x8
li x8, 0x9b9f63ef676d3e07
fmv.d.x f14, x8
li x8, 0x9000c5c23ea37a2
fmv.d.x f15, x8
li x8, 0x7bbc583eafd90537
fmv.d.x f16, x8
li x8, 0x8d70b79a5a22f76c
fmv.d.x f17, x8
li x8, 0xec2b7b03ffe1c2a4
fmv.d.x f18, x8
li x8, 0xe72e71d432cae4b2
fmv.d.x f19, x8
li x8, 0xb851efd1b9f33f5e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x64e17a955223c4a8
sd x10, 0(x9)
li x10, 0xaefb0317c43b0064
sd x10, 8(x9)
li x10, 0x5b46ef2d29f6feab
sd x10, 16(x9)
li x10, 0xd9ed1c4131ba201d
sd x10, 24(x9)
li x10, 0xbe0fc41e7a16921c
sd x10, 32(x9)
li x10, 0xa9119b83efa0b79e
sd x10, 40(x9)
li x10, 0xc171496270bc5707
sd x10, 48(x9)
li x10, 0x1aa1f67e4ac037e8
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
srlw x16, x14, x14
fmsub.d f16, f19, f20, f13, dyn
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x13
lui x13, 327680
fmv.x.d x13, f19
csrrs x20, fflags, x0
fclass.d x13, f16
csrrs x16, fflags, x0
fcvt.d.lu f18, x13, rtz
csrrs x15, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f20, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, rmm
csrrs x19, fflags, x0
li x10, 2415919050
fsw f15, 3(x10)
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x19, 33
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1830743358717117315 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 432120479515511942 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x17
csrrs x14, fflags, x0
fmaxm.s f18, f18, f13
csrrs x20, fflags, x0
srl x19, x18, x13
fle.s x20, f15, f17
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 49
c.slli x14, 23
fround.d f17, f15, rne
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x13, x20
remw x18, x16, x19
li x8, 2415919046
c.ld x15, 8(x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x13, x17, x17
sltiu x14, x18, 1537
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xor x19, x14, x17
fence.i
li x10, 2415919064
lb x16, 14(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x16, x15, x20
srai x18, x17, 32
fcvt.w.d x18, f19, dyn
csrrs x17, fflags, x0
c.ebreak
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 12(x10)
fence.i
mulhsu x17, x14, x13
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x14, x14
fmv.x.w x17, f16
csrrs x14, fflags, x0
fnmsub.d f13, f13, f20, f15, dyn
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x18
csrrs x19, fflags, x0
mulw x20, x20, x15
fcvt.l.d x15, f18, rmm
csrrs x16, fflags, x0
fsgnjn.s f15, f17, f20
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x13, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.w.x f18, x15
csrrs x13, fflags, x0
c.add x19, x20
c.or x14, x14
froundnx.d f14, f18, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.d f16, f16, f18
csrrs x16, fflags, x0
c.mv x18, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
srli x16, x20, 9
fence.i
sll x16, x16, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x20, x13, 406
c.addiw x15, 1
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.d f16, f13, f18, dyn
csrrs x16, fflags, x0
mulw x19, x20, x19
mulw x19, x20, x18
sra x13, x15, x19
li x8, 2415919032
lw x20, 8(x8)
flt.s x20, f16, f16
csrrs x19, fflags, x0
li x8, 2415919065
fsd f14, 8(x8)
csrrs x20, fflags, x0
rem x20, x14, x17
c.addi16sp sp, 16
c.slli x13, 16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x19, x13, x18
fence.i
fence.i
fmsub.d f13, f17, f16, f13, rdn
csrrs x15, fflags, x0
mulhsu x13, x13, x17
c.andi x15, -4
fmax.d f16, f19, f19
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x9)
fminm.d f14, f15, f20
csrrs x19, fflags, x0
c.or x13, x13
sltu x17, x16, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fround.s f16, f20, dyn
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 23
li x2, 2415919039
c.sdsp x17, 16(sp)
csrrwi x19, instret, 10
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, 10
fence.i
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x19, x14
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner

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