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
li x13, 0xd676f679f1cc4f37
li x14, 0xcdec5979ea0af04b
li x15, 0x527f145c895ca13b
li x16, 0xe191fc7e9e24311f
li x17, 0x1a3eb57b8c1f53df
li x18, 0x84c1698479dc5b05
li x19, 0x1cde7d24f16de775
li x20, 0xce8bd116c6713546
li x8, 0xc9a96d5180e1a598
fmv.d.x f13, x8
li x8, 0xd195c8145d26266f
fmv.d.x f14, x8
li x8, 0xa9af09913eb1e7e5
fmv.d.x f15, x8
li x8, 0x757df683787e34c8
fmv.d.x f16, x8
li x8, 0xe535ee60aa5d428e
fmv.d.x f17, x8
li x8, 0x547b6d137fded119
fmv.d.x f18, x8
li x8, 0x7e9f494b93e72bb2
fmv.d.x f19, x8
li x8, 0xa1bb4966531c83f7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdf74d74bb4e45d4f
sd x10, 0(x9)
li x10, 0x8add85c08b929334
sd x10, 8(x9)
li x10, 0x97edbaf7115f6bf5
sd x10, 16(x9)
li x10, 0xfb6147d05ce3ca29
sd x10, 24(x9)
li x10, 0xfcc2f07e79551bee
sd x10, 32(x9)
li x10, 0x5d3699209ed3eea4
sd x10, 40(x9)
li x10, 0x39397a0423241529
sd x10, 48(x9)
li x10, 0x6c1d1ac91447ab48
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
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sub x17, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fround.d f16, f16, rdn
csrrs x14, fflags, x0
fmin.s f14, f15, f16
csrrs x17, fflags, x0
c.xor x13, x13
fleq.d x14, f13, f14
csrrs x16, fflags, x0
c.slli x18, 28
lui x15, 24576
sll x16, x16, x16
fcvt.s.d f13, f19, rup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.lu.d x15, f16, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.s x19, f18, f17
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
divuw x14, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.add x18, x20
csrrwi x13, mcause, 13
fmv.w.x f15, x18
csrrs x18, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 10(x9)
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x19
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x19, x17, x20
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x15, x18, x16
remw x13, x13, x18
li x11, 2415919038
lbu x17, 15(x11)
fmul.d f19, f16, f15, dyn
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x20
fmin.d f13, f18, f15
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x12)
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x18, x16
fsub.s f19, f16, f18, rmm
csrrs x15, fflags, x0
fsgnjx.d f18, f15, f20
csrrs x14, fflags, x0
fmaxm.d f15, f19, f14
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f13, f20, f19
csrrs x19, fflags, x0
mulhu x19, x15, x13
fmaxm.s f13, f13, f16
csrrs x15, fflags, x0
c.addw x14, x13
li x10, 2415919052
fld f14, 15(x10)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919055
c.lw x13, 16(x12)
fence.i
c.addi x13, 28
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x19, x19, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srai x14, 39
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
add x14, x17, x17
mul x14, x19, x15
fence.i
c.xor x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f17, f16, rmm
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.s f14, f17, f17
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
remu x16, x20, x13
fmul.s f15, f18, f18, dyn
csrrs x15, fflags, x0
li x9, 2415919057
fld f18, 13(x9)
csrrs x13, fflags, x0
remw x16, x13, x18
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x12)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 4(x9)
csrrs x19, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 9(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x14
li x18, -9223372036854775808
csrrs x19, mcause, x18
fsub.s f18, f14, f17, dyn
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x13, dyn
csrrs x18, fflags, x0
srlw x14, x13, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x19, x19, x19
xori x19, x13, 615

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