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
li x13, 0x4b6ad446c559f874
li x14, 0x412c7b4571b3ebb5
li x15, 0x54d3116e57c2d8e7
li x16, 0xe0ed7a3ab4e28a35
li x17, 0x9014772b22d217b9
li x18, 0xc2e5f2c6f16c3332
li x19, 0x22386a3ea374607e
li x20, 0x7a7135317b2de475
li x8, 0x4db846480fb99214
fmv.d.x f13, x8
li x8, 0xa8932fe5ed65329
fmv.d.x f14, x8
li x8, 0xb41a903a0394666d
fmv.d.x f15, x8
li x8, 0xf2ade9f7250bbac5
fmv.d.x f16, x8
li x8, 0x6fd27143e7141854
fmv.d.x f17, x8
li x8, 0xeec1923a99560527
fmv.d.x f18, x8
li x8, 0x97033fee3dd16e4
fmv.d.x f19, x8
li x8, 0xae62e3734e629c69
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x822aaad9e52f13a1
sd x10, 0(x9)
li x10, 0x70c0269a843e5640
sd x10, 8(x9)
li x10, 0x3cd7b51a4448dfbc
sd x10, 16(x9)
li x10, 0xe5cc73303b26b2dc
sd x10, 24(x9)
li x10, 0x39d0c1d05e198044
sd x10, 32(x9)
li x10, 0x1284e9cde0736e50
sd x10, 40(x9)
li x10, 0x3e8ef29562880d93
sd x10, 48(x9)
li x10, 0x26a27177a79559f5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
mulhsu x16, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.d f16, f20, f18, rdn
csrrs x13, fflags, x0
csrrci x20, fflags, 3
fnmadd.d f19, f19, f20, f15, rup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x17, x20, 5
fence.i
li x13, 5042354908203317436
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x13, mtval2, x13
c.add x14, x14
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 8(x11)
csrrs x19, fflags, x0
fcvt.lu.s x15, f20, dyn
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x14, x16, x16
fadd.s f16, f19, f19, dyn
csrrs x17, fflags, x0
c.sub x15, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
c.lui x19, 0xfffff
li x17, 0 # SDModel boundary_value: integer boundary operand
sll x15, x17, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
sraiw x19, x13, 8
fence orw, w
fmax.d f15, f16, f17
csrrs x15, fflags, x0
fence.i
fence.i
fence.i
fnmadd.s f20, f18, f17, f19, dyn
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.slli x20, 51
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x14, x13, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
sll x13, x14, x18
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x14, x15
li x10, 2415919061
c.lw x15, 8(x10)
c.nop
mulhu x18, x17, x14
xor x14, x17, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x15, x17, x14
fence.i
froundnx.d f13, f17, rne
csrrs x15, fflags, x0
fltq.s x14, f18, f17
csrrs x13, fflags, x0
fdiv.d f16, f18, f18, dyn
csrrs x13, fflags, x0
fsqrt.d f17, f15, rtz
csrrs x14, fflags, x0
fminm.s f18, f20, f13
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f20, f15, f14
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x20, rdn
csrrs x13, fflags, x0
fcvtmod.w.d x15, f16, rtz
csrrs x19, fflags, x0
sltiu x17, x18, -1589
c.or x14, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 0(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli x15, x16, 49
fminm.s f16, f13, f20
csrrs x20, fflags, x0
li x2, 2415919042
c.sdsp x18, 0(sp)
fdiv.s f20, f18, f15, rne
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x18
fminm.s f17, f17, f20
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 26
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f14, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 3
li x12, 2415919062
fsw f20, 15(x12)
csrrs x17, fflags, x0
fence.i
fmv.x.d x17, f15
csrrs x18, fflags, x0
divuw x14, x20, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x15, x20
divuw x13, x17, x14
li x9, 2415919052
sd x14, 16(x9)
fleq.d x19, f18, f17
csrrs x14, fflags, x0
fmaxm.d f20, f20, f18
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x14, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.s f18, f14, f19, rtz
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9209973972355563150 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -2753597078075469200 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f18, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.l f19, x20, dyn
csrrs x15, fflags, x0
divu x19, x14, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x16, x15, 36
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 11(x10)
c.subw x15, x15
fence.i
c.xor x14, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x20, x17
slliw x13, x17, 25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f14, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.x.w x15, f15
csrrs x18, fflags, x0
fence.i
fmv.d.x f16, x16
csrrs x13, fflags, x0
mulw x18, x17, x14
rem x13, x14, x20
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x12)
and x13, x14, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
fli.d f14, 0.25
csrrs x19, fflags, x0
fence.i
c.nop
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x13, fflags, x0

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