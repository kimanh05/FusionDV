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
li x13, 0xc784b2bf89357f13
li x14, 0xa5558e8a83246318
li x15, 0x5ba01fa1eae8f974
li x16, 0x9cb8acd9b17b2c6c
li x17, 0xd21f405cfc17b0be
li x18, 0x6f7592256022ead4
li x19, 0x55bf972987fbc9f4
li x20, 0xb6a4e4bceff41a42
li x8, 0xaff170177c2e9f0f
fmv.d.x f13, x8
li x8, 0xcfd4e0955170e44f
fmv.d.x f14, x8
li x8, 0x29a96a442a4abca1
fmv.d.x f15, x8
li x8, 0x8c180042e838b362
fmv.d.x f16, x8
li x8, 0x587791cb54bc42f1
fmv.d.x f17, x8
li x8, 0xe8dc70e89efa9d37
fmv.d.x f18, x8
li x8, 0xb4af0ea3ed5b18b
fmv.d.x f19, x8
li x8, 0x46fcef4da3075f77
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x69dc59526e777a49
sd x10, 0(x9)
li x10, 0x2425b43e61506965
sd x10, 8(x9)
li x10, 0xfcc9f478a3f60f12
sd x10, 16(x9)
li x10, 0xdda02a852ee13965
sd x10, 24(x9)
li x10, 0x23e22eba7539e39f
sd x10, 32(x9)
li x10, 0x1ad42b4364800309
sd x10, 40(x9)
li x10, 0xe278c99a4e7d14ef
sd x10, 48(x9)
li x10, 0xaf053a16ad8163a0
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
sra x15, x17, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
remw x18, x17, x19
fence.i
fcvt.s.l f20, x20, dyn
csrrs x17, fflags, x0
fltq.s x15, f18, f18
csrrs x19, fflags, x0
c.li x20, -26
fmin.d f14, f19, f13
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x14, x15, -1512
fence.i
remuw x15, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x16
fcvt.wu.s x20, f19, rdn
csrrs x20, fflags, x0
feq.s x13, f19, f18
csrrs x20, fflags, x0
fnmadd.d f17, f18, f20, f17, rtz
csrrs x18, fflags, x0
fence.i
c.slli x14, 52
fcvt.d.w f16, x19
csrrs x15, fflags, x0
fltq.s x18, f19, f20
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x13, x17
fmin.d f17, f13, f20
csrrs x19, fflags, x0
fsub.d f17, f18, f13, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f17, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.srai x15, 3
fmv.x.w x16, f20
csrrs x15, fflags, x0
li x10, 2415919048
c.sw x14, 16(x10)
divu x20, x16, x14
mulhsu x14, x19, x13
fsqrt.s f20, f19, rtz
csrrs x15, fflags, x0
fli.d f13, 0x1.0p-3
csrrs x20, fflags, x0
mul x13, x20, x13
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 5(x11)
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, rtz
csrrs x16, fflags, x0
fence.i
lui x19, 73728
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x18, x16, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x18, x20, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 8(sp)
lui x18, 331776
xor x19, x19, x17
fence.i
li x13, -5287275925211523090
csrrc x19, time, x13
fence.i
mul x16, x17, x19
fli.s f13, 0.25
csrrs x19, fflags, x0
fence.i
fence.i
fence.i
fdiv.s f19, f14, f15, rdn
csrrs x19, fflags, x0
srl x19, x17, x14
fle.d x20, f15, f20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.d f20, f18, f17
csrrs x16, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x10)
feq.d x20, f16, f14
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 0(x12)
csrrs x13, fflags, x0
xor x14, x14, x19
fence.i
fnmadd.d f16, f15, f20, f13, dyn
csrrs x18, fflags, x0
li x16, -9223372036854775781
csrrs x13, mcause, x16
fminm.d f14, f16, f19
csrrs x16, fflags, x0
fminm.s f15, f13, f17
csrrs x18, fflags, x0
sltiu x14, x16, 337
fleq.s x14, f18, f18
csrrs x14, fflags, x0
mulhsu x13, x20, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, 18
fmin.s f18, f17, f18
csrrs x18, fflags, x0
srli x14, x13, 61
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x17, x19
fcvt.d.lu f18, x16, rup
csrrs x15, fflags, x0
fli.d f13, 2.5
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x14, 65
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x19, fcsr, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.xor x13, x15
sra x19, x13, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x18, rup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f14, f20, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x19, 0x3
fle.s x17, f13, f13
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, -10
froundnx.s f15, f20, rtz
csrrs x14, fflags, x0
li x12, 2415919037
sb x14, 7(x12)
addiw x13, x13, -1890
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x15, x13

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