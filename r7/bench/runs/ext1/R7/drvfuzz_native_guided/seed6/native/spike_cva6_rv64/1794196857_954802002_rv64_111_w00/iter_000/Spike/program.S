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
li x13, 0x14ccfe1b3101c964
li x14, 0x1e4cb58676701781
li x15, 0x85848ec602745691
li x16, 0x210b4e450eab5b78
li x17, 0xe07fa8203626a799
li x18, 0x94898593cfd349c2
li x19, 0x59d6f614568b29b3
li x20, 0xb9d36065e6317622
li x8, 0xb7da123164600ed7
fmv.d.x f13, x8
li x8, 0xaf7e474401482568
fmv.d.x f14, x8
li x8, 0x8c5993a4533bdb01
fmv.d.x f15, x8
li x8, 0x8183f524bdb717b7
fmv.d.x f16, x8
li x8, 0xbbda26b271641f4d
fmv.d.x f17, x8
li x8, 0xba57b4504b7f9800
fmv.d.x f18, x8
li x8, 0x17f5e3bd7b4c73e7
fmv.d.x f19, x8
li x8, 0xaa1f3d08a82c93cb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5ded9f6f4a90e16d
sd x10, 0(x9)
li x10, 0xc25bacfc1f3f1e3e
sd x10, 8(x9)
li x10, 0x7935f5bc516aa43e
sd x10, 16(x9)
li x10, 0x4e3484694aee41bf
sd x10, 24(x9)
li x10, 0x637b08c942b8d462
sd x10, 32(x9)
li x10, 0x91c180cc78e7f0d
sd x10, 40(x9)
li x10, 0xcbd40de100d138f9
sd x10, 48(x9)
li x10, 0xfb47dc6e541e3917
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
li x10, 2415919037
c.sw x14, 16(x10)
fmul.d f19, f14, f18, dyn
csrrs x13, fflags, x0
fltq.s x18, f19, f15
csrrs x18, fflags, x0
sub x19, x18, x13
fence irw, ow
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x20, fflags, x0
fcvt.lu.s x15, f16, rup
csrrs x14, fflags, x0
remw x18, x20, x15
fnmadd.s f13, f19, f13, f19, rup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
xori x13, x16, 814
sltu x20, x20, x13
fsgnjx.s f18, f15, f20
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x17, x15
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 8(sp)
li x11, 2415919036
sw x13, 3(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulw x20, x15, x15
fadd.d f17, f15, f13, dyn
csrrs x14, fflags, x0
fmadd.d f16, f18, f19, f18, rmm
csrrs x18, fflags, x0
li x12, 2415919054
lw x13, 9(x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x14, x16, 34
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 12(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x16, 53
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x13, x18, x14
fltq.s x20, f19, f14
csrrs x13, fflags, x0
fence.i
fcvt.s.l f18, x15, dyn
csrrs x15, fflags, x0
fli.d f20, 0x1.0p-15
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2415919072
c.ld x15, 0(x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x17, x14
froundnx.d f20, f15, rne
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x20, fflags, x0
li x2, 2415919067
c.swsp x17, 4(sp)
fsgnjn.s f20, f18, f17
csrrs x14, fflags, x0
slt x16, x13, x20
fsgnjx.d f17, f15, f19
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x8)
fdiv.s f16, f13, f19, rtz
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919041
ld x19, 7(x8)
c.addi x13, -9
sll x17, x18, x15
c.srai x14, 39
fence.i
fdiv.s f15, f19, f15, rne
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
addw x20, x13, x20
fli.d f19, 4.0
csrrs x14, fflags, x0
c.nop
csrrci x17, dcsr, 25
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x17, x20
fleq.s x16, f18, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x17, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x16, x20, -1259
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrci x19, mcause, 11
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x20, x20
li x14, -476377339845592512
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrs x15, dscratch0, x14
li x9, 2415919038
flw f16, 4(x9)
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x10)
fltq.d x20, f18, f16
csrrs x20, fflags, x0
fence.i
fcvt.w.d x13, f13, dyn
csrrs x17, fflags, x0
remuw x13, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f17, f18, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x20, frm, 26
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x15
c.add x20, x18
fcvt.wu.s x18, f13, rup
csrrs x16, fflags, x0
fence.i
fence.i
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x10)
mulhsu x14, x16, x14
fnmadd.s f18, f16, f13, f19, rup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sll x15, x16, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
c.mv x15, x13
xori x17, x17, 1012
csrrsi x18, dscratch0, 21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f15, f19, f20, dyn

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