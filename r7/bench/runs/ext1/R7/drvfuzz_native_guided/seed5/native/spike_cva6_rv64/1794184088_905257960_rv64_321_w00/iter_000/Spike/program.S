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
li x13, 0x97b208533bb5c8a7
li x14, 0x180aa18478b2f970
li x15, 0xe1206ec10adf7de5
li x16, 0xb0a1cb64c36e8459
li x17, 0x7df488c7e1423700
li x18, 0xe0816fd9e0eb4e68
li x19, 0x8065e5950cf40c02
li x20, 0xe3eef9b2c09e47b9
li x8, 0xfe3dc6167e2c5f5b
fmv.d.x f13, x8
li x8, 0x9b9e66c99d6413b2
fmv.d.x f14, x8
li x8, 0xbe54504768050ffd
fmv.d.x f15, x8
li x8, 0x68fc3f7cbc8373f6
fmv.d.x f16, x8
li x8, 0xd822e326c19c16d
fmv.d.x f17, x8
li x8, 0xc8cc20b9dbeac538
fmv.d.x f18, x8
li x8, 0x43aa1b094232917d
fmv.d.x f19, x8
li x8, 0x9f8833ac7c43c1a3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6846e93160b9b359
sd x10, 0(x9)
li x10, 0x73dca644ca78933
sd x10, 8(x9)
li x10, 0x94f5e8aae02c8bd2
sd x10, 16(x9)
li x10, 0xc9a1dc4751641045
sd x10, 24(x9)
li x10, 0x8f1e22c8222a1493
sd x10, 32(x9)
li x10, 0xe6172e33477db2c2
sd x10, 40(x9)
li x10, 0x514a70b9a64a641f
sd x10, 48(x9)
li x10, 0x44c00875e3b2bb91
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x16, x14, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 45
fminm.d f20, f19, f15
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x18
flt.d x17, f16, f13
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, rmm
csrrs x20, fflags, x0
srlw x18, x16, x14
fsgnjx.s f18, f19, f14
csrrs x20, fflags, x0
addw x14, x18, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x18, 22
fltq.s x15, f20, f19
csrrs x20, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x11)
divu x20, x18, x18
fsgnjx.s f20, f19, f16
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x15, rdn
csrrs x19, fflags, x0
c.nop
fleq.d x13, f19, f19
csrrs x20, fflags, x0
fcvt.d.lu f13, x18, rtz
csrrs x14, fflags, x0
slti x16, x14, -1809
sltu x17, x15, x17
fence.i
c.andi x13, 20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fcvt.lu.d x14, f17, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f20, f17, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f18, f16, f17, f17, rdn
csrrs x19, fflags, x0
fleq.s x18, f13, f19
csrrs x14, fflags, x0
slt x20, x15, x14
fleq.d x20, f15, f15
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.l f14, x14, dyn
csrrs x17, fflags, x0
fli.s f17, 0x1.0p-8
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
addw x14, x18, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x16, dyn
csrrs x18, fflags, x0
remw x18, x17, x18
c.li x19, -26
or x20, x13, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
fence.i
fence.i
fcvt.wu.s x18, f13, dyn
csrrs x13, fflags, x0
li x10, 2415919041
fsd f16, 13(x10)
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x17, x17, x17
divw x16, x16, x20
fence.i
fence.i
fence.i
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x10)
fmax.s f13, f18, f14
csrrs x20, fflags, x0
remuw x19, x13, x20
fsgnjn.s f14, f13, f17
csrrs x19, fflags, x0
srli x13, x14, 42
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x15, dyn
csrrs x20, fflags, x0
fnmsub.d f16, f15, f20, f20, rne
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x16, x18, 6
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x9)
divu x18, x20, x17
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x13, x15
fnmsub.d f17, f14, f20, f18, dyn
csrrs x16, fflags, x0
fcvt.s.lu f19, x17, rtz
csrrs x19, fflags, x0
fence.i
addi x14, x15, -1769
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x20, fflags, x0
li x12, 2415919051
ld x20, 3(x12)
csrrci x18, instret, 19
divuw x20, x20, x19
fmv.x.d x13, f13
csrrs x18, fflags, x0
li x19, 7390666021884822636
csrrw x18, dscratch0, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x14, 48
mulhu x13, x15, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 49
mulhsu x17, x14, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x19, x15, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
srliw x14, x13, 19
fround.d f13, f20, rup
csrrs x14, fflags, x0
fence o, o
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.s f13, f20, f13, rne
csrrs x20, fflags, x0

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