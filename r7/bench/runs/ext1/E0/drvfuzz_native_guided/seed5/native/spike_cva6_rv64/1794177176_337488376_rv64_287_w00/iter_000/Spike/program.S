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
li x13, 0x88127362a2e24022
li x14, 0x99c14732aa9a46d3
li x15, 0x952cc8c41d079851
li x16, 0x176b9448ec322cad
li x17, 0x926ca9879aa9f07
li x18, 0x4f5173e639514221
li x19, 0x73a0968493653c5e
li x20, 0x1ca880128c9c9be0
li x8, 0x1db6a351f8d2aada
fmv.d.x f13, x8
li x8, 0x28c4d862a44a3701
fmv.d.x f14, x8
li x8, 0x751fcb46ee3618c2
fmv.d.x f15, x8
li x8, 0x7f7309d5b2cd6546
fmv.d.x f16, x8
li x8, 0x7fb8f615b71ed631
fmv.d.x f17, x8
li x8, 0x1ba9c074df752e9f
fmv.d.x f18, x8
li x8, 0x960aeae5ef8685d1
fmv.d.x f19, x8
li x8, 0xfc1af97130065742
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4891f8757ebd12fc
sd x10, 0(x9)
li x10, 0x5597c7b3e7757c42
sd x10, 8(x9)
li x10, 0x9c7b24a1a14efa85
sd x10, 16(x9)
li x10, 0x3abbb82b75098c48
sd x10, 24(x9)
li x10, 0x810e9ae6f132df61
sd x10, 32(x9)
li x10, 0x193491412e81517c
sd x10, 40(x9)
li x10, 0x5dc2b48e5a74a1b
sd x10, 48(x9)
li x10, 0x6f8120035f6855ea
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
fence.i
fcvt.d.wu f16, x16
csrrs x15, fflags, x0
flt.s x20, f14, f14
csrrs x16, fflags, x0
fminm.d f16, f19, f13
csrrs x15, fflags, x0
fsgnjn.s f19, f14, f15
csrrs x17, fflags, x0
mul x19, x17, x16
fli.s f17, -1.0
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x20, x15, 10
fmaxm.d f17, f16, f20
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f13, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
andi x17, x15, -567
fltq.s x20, f13, f20
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x17, fflags, x0
c.addi16sp sp, 16
fleq.d x19, f19, f15
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x16
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x16, x19
li x12, 2415919040
lb x17, 14(x12)
fcvt.w.s x18, f18, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
c.srai x14, 48
slli x19, x16, 27
fsgnjn.s f17, f19, f14
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, 27
subw x18, x16, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
sll x16, x17, x17
fmin.s f18, f17, f16
csrrs x16, fflags, x0
li x17, -6865611322001252431
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x13, dscratch0, x17
flt.s x16, f19, f19
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x18, x14
slli x20, x14, 37
c.ebreak
fence.i
fmsub.s f17, f20, f19, f20, rmm
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x20, dyn
csrrs x19, fflags, x0
fcvt.d.l f16, x20, rup
csrrs x20, fflags, x0
srli x16, x17, 38
divuw x19, x15, x13
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x14, x17, x19
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x20
fmadd.d f20, f14, f14, f19, dyn
csrrs x13, fflags, x0
fdiv.d f16, f20, f13, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 10(x8)
c.and x14, x15
fle.s x17, f15, f14
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 11(x8)
mulhu x18, x15, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x18
froundnx.s f19, f20, rup
csrrs x18, fflags, x0
fence.i
c.srai x13, 52
fmadd.s f17, f18, f13, f13, rne
csrrs x19, fflags, x0
fmv.x.w x15, f13
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f18, f16, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 11(x8)
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x20, x13
fcvt.d.s f17, f16
csrrs x13, fflags, x0
remw x15, x19, x17
fcvt.s.d f15, f19, rmm
csrrs x18, fflags, x0
fmax.s f17, f18, f20
csrrs x16, fflags, x0
lui x17, 770048
c.lui x17, 0xfffe2
c.nop
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvtmod.w.d x13, f13, rtz
csrrs x13, fflags, x0
mulhsu x18, x15, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slt x17, x20, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13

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