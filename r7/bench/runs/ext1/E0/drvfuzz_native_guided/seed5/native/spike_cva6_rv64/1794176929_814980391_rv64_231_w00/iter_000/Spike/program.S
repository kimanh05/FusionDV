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
li x13, 0x312d2d39f1251937
li x14, 0x28f4de1bb79f702f
li x15, 0x19d99ee83b47feba
li x16, 0x6e6d1c3e655e7fb6
li x17, 0x798791c35198aa71
li x18, 0x35dfaf0b20d2b701
li x19, 0x5c35a242fce687ab
li x20, 0x5572798bbc04e73
li x8, 0x33a28298d0fcb00c
fmv.d.x f13, x8
li x8, 0x8d51ebf14f5b237e
fmv.d.x f14, x8
li x8, 0x3b8fcd981f809ee2
fmv.d.x f15, x8
li x8, 0x416463268eca0895
fmv.d.x f16, x8
li x8, 0xec7b4f3f525148fe
fmv.d.x f17, x8
li x8, 0xf8cd467e5400281c
fmv.d.x f18, x8
li x8, 0x3c22018416f0f0c2
fmv.d.x f19, x8
li x8, 0xe2d12b69a0992c78
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbf46fbd8d09c91f4
sd x10, 0(x9)
li x10, 0x123f257a66d1de5d
sd x10, 8(x9)
li x10, 0x838b14b1d09eb7d7
sd x10, 16(x9)
li x10, 0x42cc117dc702ac08
sd x10, 24(x9)
li x10, 0xaeb45197ec6f7177
sd x10, 32(x9)
li x10, 0xa16132b8e3f025bc
sd x10, 40(x9)
li x10, 0xde94c1d927fe3a2b
sd x10, 48(x9)
li x10, 0xe30541520c774005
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
fleq.d x16, f18, f17
csrrs x16, fflags, x0
fence.i
fsqrt.s f14, f17, dyn
csrrs x18, fflags, x0
divw x14, x18, x13
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 7(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x19
srli x18, x14, 57
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 0(sp)
li x2, 2415919060
c.ldsp x20, 16(sp)
fmadd.s f15, f15, f13, f20, rtz
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.d f19, f13, f13, f20, rup
csrrs x17, fflags, x0
fence.i
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x14, x18
mulhsu x13, x17, x15
li x16, -6033041667890432466
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x20, instret, x16
fence.i
li x10, 2415919032
fsd f15, 1(x10)
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, dyn
csrrs x15, fflags, x0
c.and x13, x14
csrrsi x16, fflags, 10
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x9)
mulhu x19, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnj.d f17, f13, f16
csrrs x16, fflags, x0
lui x13, 303104
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fcvt.s.d f20, f16, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x20, f20, f17
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 37
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x18, x13, x13
c.or x15, x13
mulw x14, x14, x19
fence.i
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 3(x10)
csrrs x15, fflags, x0
fltq.s x18, f17, f17
csrrs x14, fflags, x0
divu x19, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f18, f16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
subw x19, x15, x13
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 12(sp)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x19
csrrs x17, fflags, x0
fence.i
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 12(x8)
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 2(x12)
csrrs x13, fflags, x0
froundnx.d f17, f20, rmm
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvtmod.w.d x15, f18, rtz
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x20, x13, 322
flt.d x14, f18, f20
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x18, x20
fence.i
c.addw x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f19, f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.s x17, f16, rdn
csrrs x13, fflags, x0
fround.s f19, f18, rup
csrrs x16, fflags, x0
mulw x20, x15, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x18, x17, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.s f13, f15, f19, f17, rdn
csrrs x18, fflags, x0
mul x13, x18, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 40
li x14, -1555923578418306472
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x17, mtval, x14
fclass.s x14, f20
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 1
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fmv.w.x f20, x19
csrrs x18, fflags, x0
mulh x18, x15, x13
fcvtmod.w.d x13, f18, rtz
csrrs x20, fflags, x0
fcvt.s.lu f13, x17, rdn
csrrs x15, fflags, x0
fsgnj.s f18, f14, f16
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f16, f15, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 1(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
subw x17, x18, x19
c.srai x15, 61
fli.s f13, 3.0
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup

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