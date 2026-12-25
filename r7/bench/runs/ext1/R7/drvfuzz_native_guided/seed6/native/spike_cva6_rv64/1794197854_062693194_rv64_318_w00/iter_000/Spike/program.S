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
li x13, 0x6e46ca374c92e2c3
li x14, 0x8520abe1fe31394e
li x15, 0x4d9208bf8e811a5
li x16, 0x3cc1a1681e59e5dd
li x17, 0xd74574043adbe0a4
li x18, 0x8bf9c9c790a6a9b4
li x19, 0xcf23711959f48d5b
li x20, 0x6196be8fad2ce23d
li x8, 0x7a0a144e4bcd5361
fmv.d.x f13, x8
li x8, 0xe67281c94be4f705
fmv.d.x f14, x8
li x8, 0x5aaa39f06626ed40
fmv.d.x f15, x8
li x8, 0xa87ab5fc36654a0f
fmv.d.x f16, x8
li x8, 0x1dd3bdce50ceb4b
fmv.d.x f17, x8
li x8, 0x85912b132ecdf0c6
fmv.d.x f18, x8
li x8, 0x5f3dfdaefe9779d8
fmv.d.x f19, x8
li x8, 0x46dbbda1d16e7a46
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7f9fd7be8d0d9da4
sd x10, 0(x9)
li x10, 0xbd6ef2505bb097a3
sd x10, 8(x9)
li x10, 0xb5f67c79c2bd5cf4
sd x10, 16(x9)
li x10, 0xd4953720e510fe71
sd x10, 24(x9)
li x10, 0x41c005dc241da237
sd x10, 32(x9)
li x10, 0xe81ebdee423155de
sd x10, 40(x9)
li x10, 0x119d8f1a6208a97b
sd x10, 48(x9)
li x10, 0xf126904fa8cfe261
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
c.addiw x16, -9
fence.i
c.ebreak
sub x19, x15, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, dyn
csrrs x19, fflags, x0
divw x14, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x19
fence.i
fmv.d.x f20, x13
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
addi x20, x20, -973
csrrsi x13, frm, 15
fnmsub.s f15, f17, f17, f19, dyn
csrrs x15, fflags, x0
csrrsi x15, fcsr, 31
li x12, 2415919036
ld x16, 8(x12)
fmax.d f20, f20, f20
csrrs x18, fflags, x0
li x10, 2415919065
sw x20, 11(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
froundnx.s f19, f15, rne
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x15, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 4
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x16, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x13, x20, x16
fminm.s f16, f15, f18
csrrs x14, fflags, x0
fsub.s f19, f15, f15, rup
csrrs x14, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 13(x10)
csrrs x20, fflags, x0
li x20, 3048279571471893894
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x19, mtval2, x20
fltq.d x20, f19, f15
csrrs x13, fflags, x0
fcvt.s.lu f16, x20, dyn
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fadd.s f15, f16, f15, rup
csrrs x17, fflags, x0
mulw x15, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
ori x16, x15, -1868
divu x19, x16, x18
fsgnj.s f13, f19, f19
csrrs x17, fflags, x0
fltq.s x15, f16, f14
csrrs x13, fflags, x0
fence.i
fmax.d f17, f16, f16
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x19, x16, x13
li x2, 2415919070
c.swsp x20, 0(sp)
fence.i
fsqrt.d f15, f17, dyn
csrrs x13, fflags, x0
fence.i
fsqrt.d f14, f18, rtz
csrrs x13, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f17, f14, f20
csrrs x20, fflags, x0
flt.d x14, f20, f14
csrrs x15, fflags, x0
fmv.x.w x14, f16
csrrs x20, fflags, x0
c.and x13, x13
sltu x15, x17, x13
slt x13, x18, x18
fence.i
li x10, 2415919059
c.sd x14, 0(x10)
c.lui x17, 0xc
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
fdiv.d f14, f18, f16, dyn
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x14, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
or x15, x20, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x18
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f16, f17, f16, rmm
csrrs x18, fflags, x0
li x20, 3796546861520337084
csrrw x18, dpc, x20
li x12, 2415919059
lw x15, 8(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 303937474 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1188379331 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 29
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
fmax.d f18, f13, f17
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fcvtmod.w.d x18, f19, rtz
csrrs x15, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x10)
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x17, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fmul.d f19, f17, f17, rmm
csrrs x20, fflags, x0
c.mv x18, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x19, x15, 1314
fcvt.w.s x19, f13, rup
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x17, x19
mul x18, x19, x16
fence.i
li x2, 2415919053
c.sdsp x14, 0(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fmin.d f17, f14, f20
csrrs x17, fflags, x0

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