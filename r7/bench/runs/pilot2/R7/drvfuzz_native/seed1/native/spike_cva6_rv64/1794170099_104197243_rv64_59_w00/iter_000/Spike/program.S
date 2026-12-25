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
li x13, 0x602db7664d84ac8
li x14, 0xb78dafcdc09562b
li x15, 0xdbb79594695fa645
li x16, 0xa77f44388fcb476
li x17, 0x617f95649a4d6a36
li x18, 0xca6a5a7de0371bf9
li x19, 0xc8957840385ac674
li x20, 0x439ac6232c248518
li x8, 0x3e206a5054acf95d
fmv.d.x f13, x8
li x8, 0xc4e05528ac5b7801
fmv.d.x f14, x8
li x8, 0xf7550032c93845f4
fmv.d.x f15, x8
li x8, 0x8776cdcdb118f7e7
fmv.d.x f16, x8
li x8, 0x5dd1b64bd72fc7b5
fmv.d.x f17, x8
li x8, 0xa8782817743e56a3
fmv.d.x f18, x8
li x8, 0xe8fe136da541fd6b
fmv.d.x f19, x8
li x8, 0x5da4b71e84b8ca3d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdb8108ea1fc02bc9
sd x10, 0(x9)
li x10, 0xc92fd7b831e50d93
sd x10, 8(x9)
li x10, 0x1b380e3c22c927bf
sd x10, 16(x9)
li x10, 0x8e2ef5a122d41109
sd x10, 24(x9)
li x10, 0x3eda5ecb24bd01
sd x10, 32(x9)
li x10, 0xd70f41e82dfa1197
sd x10, 40(x9)
li x10, 0xaebdda12d60994bf
sd x10, 48(x9)
li x10, 0xdeea8f89d41cd5f2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
srlw x19, x19, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x19, x15
mul x20, x16, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, rdn
csrrs x14, fflags, x0
fle.d x13, f18, f14
csrrs x17, fflags, x0
fence.i
fsgnj.s f14, f16, f14
csrrs x17, fflags, x0
fence.i
flt.d x16, f19, f19
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 44
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x20, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x20
mulhu x18, x15, x15
li x11, 2415919046
c.sd x14, 16(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sll x20, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add x16, x16, x18
fmax.d f20, f20, f14
csrrs x17, fflags, x0
fnmadd.s f20, f15, f16, f19, rmm
csrrs x19, fflags, x0
fltq.d x19, f18, f20
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x15, x13, x17
or x20, x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
ori x13, x14, -831
froundnx.d f20, f17, dyn
csrrs x20, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
mul x13, x16, x13
slliw x13, x14, 26
csrrwi x19, cycle, 24
c.nop
fsub.s f20, f15, f18, rup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x20
fmsub.d f16, f19, f13, f20, dyn
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x19, x16, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, 6
li x9, 2415919046
fsd f20, 5(x9)
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x18, x17, x15
li x18, 0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x16, mcause, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 0(x12)
csrrs x18, fflags, x0
fltq.s x19, f13, f18
csrrs x14, fflags, x0
fdiv.d f15, f14, f15, dyn
csrrs x15, fflags, x0
fence.i
fsqrt.d f16, f18, dyn
csrrs x19, fflags, x0
c.sub x13, x15
c.and x14, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x17, x15
fcvt.wu.s x17, f17, rup
csrrs x15, fflags, x0
fleq.s x18, f16, f17
csrrs x16, fflags, x0
sltu x18, x14, x16
mulhu x16, x13, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, dyn
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, rtz
csrrs x20, fflags, x0
feq.s x15, f13, f15
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x15, x15
c.srai x14, 1
fmin.d f18, f16, f17
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x13
fcvt.d.w f18, x18
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srai x15, 6
li x19, 19
csrrw x15, fflags, x19
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -3773147060723991379 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 6840791103317687946 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.d f19, f13, f18, f18, rmm
csrrs x14, fflags, x0
li x10, 2415919047
c.sd x15, 0(x10)
divw x14, x17, x18
fminm.s f15, f18, f20
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ori x15, x20, -1940
c.mv x14, x16
divu x16, x14, x15
c.nop
c.sub x15, x13
li x9, 2415919048
fsd f19, 0(x9)
csrrs x14, fflags, x0
fcvt.d.lu f20, x18, rmm
csrrs x17, fflags, x0
fence.i
flt.s x16, f16, f14
csrrs x20, fflags, x0
fmsub.s f19, f19, f16, f18, dyn
csrrs x16, fflags, x0
fmv.x.w x15, f16
csrrs x16, fflags, x0
divu x18, x16, x14
fadd.s f13, f13, f13, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 2(x8)
csrrs x20, fflags, x0
fmv.x.d x18, f18
csrrs x13, fflags, x0
fence.i
andi x13, x18, 970
fence.i
c.sub x15, x14
li x12, 2415919070
ld x15, 12(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fdiv.d f19, f20, f20, rdn
csrrs x19, fflags, x0
fnmadd.s f15, f20, f16, f16, dyn
csrrs x14, fflags, x0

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