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
li x13, 0xeb554346b6d7c26c
li x14, 0x216bbaeeaf96744b
li x15, 0xf5eab6635a7f3c3b
li x16, 0x19f132efd3731b6a
li x17, 0x7078824354881336
li x18, 0x2eb64cd710f96ec3
li x19, 0x3a46ebeaf70378f2
li x20, 0xbf30ea9ba348a617
li x8, 0x5e153b230f4715ca
fmv.d.x f13, x8
li x8, 0xbb3166b4bfbc0532
fmv.d.x f14, x8
li x8, 0xe4deec17bfc60f96
fmv.d.x f15, x8
li x8, 0xb18a35bd6974fdad
fmv.d.x f16, x8
li x8, 0x5b0aae98bd519bcf
fmv.d.x f17, x8
li x8, 0x26250290fccd2291
fmv.d.x f18, x8
li x8, 0x34e97f9ea5906558
fmv.d.x f19, x8
li x8, 0x200fdcad6f8c8a85
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4f9c8628acf0320e
sd x10, 0(x9)
li x10, 0xd1908eecef99de57
sd x10, 8(x9)
li x10, 0xbe7776dab685c602
sd x10, 16(x9)
li x10, 0xf97122a29a9361d3
sd x10, 24(x9)
li x10, 0x603988ab00681d6c
sd x10, 32(x9)
li x10, 0x3c03415cc46ef813
sd x10, 40(x9)
li x10, 0x68cda64c2164a3f1
sd x10, 48(x9)
li x10, 0xf60ca6d2a545641f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmaxm.s f13, f15, f17
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f20, f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x18, f19, f18
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x13, x19, 19
divuw x17, x18, x14
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x14, x15
fcvt.s.lu f13, x16, rup
csrrs x13, fflags, x0
fcvt.d.wu f13, x13
csrrs x15, fflags, x0
flt.d x14, f20, f14
csrrs x18, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 14(x10)
fleq.s x14, f20, f16
csrrs x16, fflags, x0
li x8, 2415919068
lb x20, 13(x8)
fence.i
fence.i
c.addw x15, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 14(x12)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
div x20, x15, x16
fmsub.s f15, f13, f13, f19, rtz
csrrs x17, fflags, x0
fmsub.d f13, f13, f18, f18, rtz
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919067
c.sd x14, 16(x8)
csrrci x18, dscratch0, 1
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x13, x14
fence.i
remu x14, x16, x16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x13, x17
fminm.s f15, f18, f20
csrrs x16, fflags, x0
fmul.d f14, f18, f18, rup
csrrs x19, fflags, x0
li x2, 2415919066
c.lwsp x20, 12(sp)
csrrwi x20, time, 28
li x8, 2415919039
sh x14, 4(x8)
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 13(x9)
li x13, 2122584459281244116
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x13, time, x13
fle.s x19, f17, f19
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x20
csrrs x15, fflags, x0
mulw x16, x19, x18
fmax.d f14, f15, f19
csrrs x15, fflags, x0
fnmsub.d f15, f20, f13, f20, rmm
csrrs x16, fflags, x0
c.srai x15, 57
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f17, f14, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.d f20, f18, f19, f13, rdn
csrrs x15, fflags, x0
divuw x16, x17, x13
c.addw x15, x13
fle.s x16, f13, f20
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fence.i
fadd.d f20, f14, f15, rmm
csrrs x18, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, rdn
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x15, x20
fence.i
fence.i
xor x20, x19, x18
li x12, 2415919072
lhu x17, 10(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f15, f18, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f15, f13, f16, rne
csrrs x16, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 5(x11)
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x18, x17, x19
ori x20, x14, 277
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f18, f19, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sll x19, x19, x15
froundnx.s f15, f13, rmm
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x19
fle.s x15, f16, f16
csrrs x13, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 6(x9)
csrrs x16, fflags, x0
remuw x20, x13, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 21
c.addi16sp sp, 16
fmsub.d f15, f17, f17, f17, rup
csrrs x13, fflags, x0
fence.i
fence r, o
fence.i
fmin.d f15, f20, f18
csrrs x13, fflags, x0
li x12, 2415919038
fsw f17, 12(x12)
csrrs x18, fflags, x0
fcvt.w.d x14, f14, dyn
csrrs x18, fflags, x0
fli.d f20, 256.0
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x10)
li x12, 2415919056
lw x17, 14(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.w f20, x19, dyn
csrrs x19, fflags, x0
c.nop
c.li x13, 24
fclass.s x17, f16
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 13
fnmadd.s f19, f14, f16, f16, rdn
csrrs x14, fflags, x0
c.andi x15, -8
li x8, 2415919054
flw f17, 12(x8)
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x13, x20
csrrwi x14, dscratch0, 28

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