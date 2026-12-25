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
li x13, 0x655fce2577565143
li x14, 0x73823f7475705251
li x15, 0xbc27fc4344d23851
li x16, 0x271586d41de4289b
li x17, 0x7b6479b4f8f9406a
li x18, 0x360c20c36543dfc9
li x19, 0x4924c8222211f555
li x20, 0x8af9ebee8d434a0f
li x8, 0xdb7d5c2901251ac1
fmv.d.x f13, x8
li x8, 0x39d20797efbb77e4
fmv.d.x f14, x8
li x8, 0xd224d986c6d5f637
fmv.d.x f15, x8
li x8, 0x83fee36d9823feaa
fmv.d.x f16, x8
li x8, 0xc87aa8893878af6b
fmv.d.x f17, x8
li x8, 0xc0a610ede7d27e5d
fmv.d.x f18, x8
li x8, 0xe559e85842488a9b
fmv.d.x f19, x8
li x8, 0xbe93545df189707
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x39077657bd18b770
sd x10, 0(x9)
li x10, 0xe04d14f37da9a47d
sd x10, 8(x9)
li x10, 0x7a8eae46b938844d
sd x10, 16(x9)
li x10, 0x2ad4fe8914ee4905
sd x10, 24(x9)
li x10, 0xff851ad75d8dcae3
sd x10, 32(x9)
li x10, 0x8d48123c2e9270f4
sd x10, 40(x9)
li x10, 0x41acde6aa63d4c03
sd x10, 48(x9)
li x10, 0xeac355f8207bc429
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
c.subw x13, x14
fmaxm.d f20, f18, f14
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remw x18, x19, x17
fence ir, iow
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x19
fence.i
flt.s x15, f15, f19
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
xori x13, x19, 847
li x19, -4168655925773524859
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x20, dscratch1, x19
or x17, x20, x18
mulh x14, x20, x13
srli x13, x19, 39
addiw x20, x19, 947
fcvt.d.l f17, x16, rmm
csrrs x16, fflags, x0
li x12, 2415919061
fsd f15, 14(x12)
csrrs x16, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 3(x10)
csrrs x19, fflags, x0
li x14, -1489154654127147059
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch0, x14
c.addw x14, x15
fcvt.wu.d x18, f13, dyn
csrrs x20, fflags, x0
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 0(sp)
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 17
fsgnjx.s f15, f13, f19
csrrs x20, fflags, x0
fclass.d x13, f16
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x20
fcvt.s.d f19, f17, dyn
csrrs x20, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 10(x11)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x9)
c.and x13, x15
fence.i
li x12, 2415919060
c.lw x13, 16(x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
mul x20, x16, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f16, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.d f14, f15, f20
csrrs x20, fflags, x0
fcvt.w.s x19, f20, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slti x17, x19, 1033
fcvt.wu.d x15, f13, dyn
csrrs x18, fflags, x0
li x13, 25
csrrc x17, fflags, x13
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 7(x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x20, fflags, x0
fltq.s x19, f18, f17
csrrs x17, fflags, x0
fsgnj.s f18, f16, f16
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
divu x13, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.d f17, f13, f17, f17, rne
csrrs x16, fflags, x0
fsub.s f16, f16, f20, rtz
csrrs x20, fflags, x0
flt.d x20, f16, f18
csrrs x20, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x20, x17, x17
remw x17, x13, x17
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x13, x16, x18
sll x19, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.d f17, f14, f17
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x14, x13, 111
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x13
csrrs x18, fflags, x0
divw x20, x19, x20
remw x17, x14, x17
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
srli x13, x15, 21
li x2, 2415919036
c.sdsp x16, 0(sp)
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x19, x13, x18
li x2, 2415919072
c.sdsp x18, 8(sp)
flt.s x13, f19, f20
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divw x16, x17, x18
slli x15, x15, 53
fcvt.lu.d x17, f14, dyn
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x16, x14, 1358
fsub.d f15, f20, f15, rup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, -373
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
srlw x17, x16, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x19
csrrs x17, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, -28
fminm.s f18, f17, f19
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsqrt.s f13, f14, rtz
csrrs x16, fflags, x0
fence.i
fminm.d f17, f17, f17
csrrs x17, fflags, x0
remu x13, x19, x19
fltq.s x14, f17, f17
csrrs x14, fflags, x0
fnmsub.s f13, f20, f13, f17, dyn
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup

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