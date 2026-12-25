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
li x13, 0xfdd6ac8404046646
li x14, 0x1ae47cc14eacbf6c
li x15, 0xc93295b2dda607c5
li x16, 0x7520fff602721ec7
li x17, 0x4ec0b68d61d17275
li x18, 0xdd5eee3dc546cf1e
li x19, 0x3c3bcf93b709c2a8
li x20, 0xe1ff781a9f8d61b0
li x8, 0x40bf957be4089b5f
fmv.d.x f13, x8
li x8, 0xdaf17fbe340acbbc
fmv.d.x f14, x8
li x8, 0x7e17989f4c3fae70
fmv.d.x f15, x8
li x8, 0xe172230b0968267
fmv.d.x f16, x8
li x8, 0xa0abfa5dbf0121e0
fmv.d.x f17, x8
li x8, 0x8aed1858fe4fb058
fmv.d.x f18, x8
li x8, 0x4de211e7232d5514
fmv.d.x f19, x8
li x8, 0x1dac8c2ec4f113e6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd8638443087f7f90
sd x10, 0(x9)
li x10, 0x8244a7573444816e
sd x10, 8(x9)
li x10, 0x720592208b6a694
sd x10, 16(x9)
li x10, 0x6209bbd1223ef0d
sd x10, 24(x9)
li x10, 0xf746a961b5f210cf
sd x10, 32(x9)
li x10, 0x3244ce3dc6ebb4a
sd x10, 40(x9)
li x10, 0xc6de655960fa6aac
sd x10, 48(x9)
li x10, 0x9632cea122b13c84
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
c.addi x19, 17
fli.s f20, 0.5
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x18, x15
fdiv.s f17, f16, f18, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f15, f19, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919037
c.sdsp x17, 16(sp)
c.or x14, x13
li x10, 2415919068
c.sd x14, 8(x10)
fleq.s x15, f17, f15
csrrs x13, fflags, x0
feq.d x13, f17, f17
csrrs x18, fflags, x0
fence.i
fli.d f17, 256.0
csrrs x13, fflags, x0
li x11, 2415919034
c.lw x13, 4(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhu x16, x13, x17
fleq.d x18, f13, f17
csrrs x16, fflags, x0
fcvt.wu.d x19, f15, dyn
csrrs x14, fflags, x0
fmin.d f20, f13, f13
csrrs x18, fflags, x0
fence.i
li x13, -6959865444842099826
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrc x13, mtval, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
addw x15, x19, x18
fcvt.s.w f20, x19, dyn
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slt x16, x18, x15
fence.i
fli.d f19, 0x1.0p-3
csrrs x20, fflags, x0
fltq.d x16, f15, f15
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x18, dyn
csrrs x17, fflags, x0
fence.i
mulhu x15, x14, x14
c.sub x15, x13
fmaxm.s f19, f18, f16
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8106567833599743059 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4505925267285027570 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x17, x14, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 42
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x18, x14
fence.i
sltiu x19, x17, -723
mul x13, x17, x14
c.addiw x13, -8
li x12, 2415919057
sh x19, 7(x12)
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 14(x12)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 5(x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x19
csrrs x20, fflags, x0
add x15, x19, x17
c.xor x14, x14
fence.i
mulw x14, x16, x20
fcvt.s.d f17, f19, rdn
csrrs x15, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 12(sp)
div x17, x18, x18
flt.s x13, f17, f16
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x20, 55
fclass.s x15, f20
csrrs x19, fflags, x0
fsgnjn.s f16, f16, f13
csrrs x19, fflags, x0
fcvt.lu.s x20, f20, rtz
csrrs x16, fflags, x0
csrrsi x18, dcsr, 31
fmin.s f18, f14, f17
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x16, dyn
csrrs x19, fflags, x0
fleq.s x19, f18, f19
csrrs x15, fflags, x0
mulhsu x13, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x14, x18, 55
li x2, 2415919053
c.swsp x17, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x11, 2415919066
sh x20, 2(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
sra x20, x13, x17
fleq.s x18, f15, f15
csrrs x16, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x17, x13, x18
c.li x20, 3
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x20
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x18, x19
li x8, 2415919040
fld f19, 7(x8)
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
xori x14, x17, 89
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x13, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x19, x17, x18
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6231934874692125551
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x20, time, x19
froundnx.d f17, f17, dyn
csrrs x16, fflags, x0
c.andi x14, 28
fleq.s x19, f17, f18
csrrs x15, fflags, x0
fsqrt.d f18, f14, rdn
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, rdn
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access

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