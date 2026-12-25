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
li x13, 0x90e61e8aaa06f89d
li x14, 0x48b5c67d490c2170
li x15, 0x6f1d7316b1466135
li x16, 0xa56b08f31697e27a
li x17, 0x3a0ba12378c1ae
li x18, 0x293d6207ffb534f2
li x19, 0x1ab4f902b66966a9
li x20, 0x5191f8d9ca47d19e
li x8, 0x7319d0d5c701db65
fmv.d.x f13, x8
li x8, 0xb4b66e603dafc025
fmv.d.x f14, x8
li x8, 0x7a4f0101856ef927
fmv.d.x f15, x8
li x8, 0xf0a0d383b6bbe40c
fmv.d.x f16, x8
li x8, 0x5fe1e49609d61147
fmv.d.x f17, x8
li x8, 0xc1b1929f1138bf81
fmv.d.x f18, x8
li x8, 0x8aefe0b63d25753b
fmv.d.x f19, x8
li x8, 0x57ab9627f5a2446c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbaf66553ea1b5eb7
sd x10, 0(x9)
li x10, 0xc31f2fdd794f4e6
sd x10, 8(x9)
li x10, 0x60ce053f678ee04a
sd x10, 16(x9)
li x10, 0x78762ebcc9b08fc8
sd x10, 24(x9)
li x10, 0x40ba3e75c460467f
sd x10, 32(x9)
li x10, 0x4afdb5398a172124
sd x10, 40(x9)
li x10, 0xbb156fe3472c8a47
sd x10, 48(x9)
li x10, 0xd30c388f43b85bc8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x17, x14, -1036
c.addiw x19, -8
subw x16, x18, x16
fround.d f16, f16, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.d f20, f19, f15
csrrs x18, fflags, x0
fmaxm.d f13, f18, f20
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f20, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x20, x18, x20
fence.i
addw x17, x18, x18
fence.i
fsub.d f17, f16, f16, dyn
csrrs x19, fflags, x0
feq.s x19, f14, f13
csrrs x18, fflags, x0
li x2, 2415919059
c.sdsp x18, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sraiw x17, x15, 7
fcvt.s.d f16, f14, rup
csrrs x20, fflags, x0
fmin.d f18, f15, f14
csrrs x18, fflags, x0
fence.i
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 11(x9)
flt.s x13, f13, f13
csrrs x19, fflags, x0
fmv.w.x f16, x20
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addi x14, x18, -1888
li x2, 2415919071
c.lwsp x15, 0(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, rdn
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fcvt.d.s f15, f18
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fmadd.s f19, f13, f20, f17, dyn
csrrs x20, fflags, x0
c.or x15, x15
mulw x19, x15, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 0(x10)
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x17
li x2, 2415919048
c.ldsp x16, 16(sp)
fsgnjx.s f13, f18, f19
csrrs x20, fflags, x0
fadd.d f16, f15, f14, dyn
csrrs x14, fflags, x0
froundnx.s f14, f19, dyn
csrrs x15, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f13, f19, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.s f17, f15, f20
csrrs x19, fflags, x0
c.lui x14, 0x6
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x16, x20, 655
li x2, 2415919046
c.sdsp x17, 16(sp)
li x9, 2415919047
fsw f13, 13(x9)
csrrs x17, fflags, x0
fmv.w.x f19, x13
csrrs x18, fflags, x0
fence.i
fmax.d f13, f15, f14
csrrs x14, fflags, x0
fence.i
li x17, 11
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x13, mcause, x17
c.addi16sp sp, 16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x14, x17, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x15
fsub.d f20, f20, f20, rmm
csrrs x19, fflags, x0
fle.d x18, f18, f20
csrrs x16, fflags, x0
fminm.s f17, f19, f17
csrrs x14, fflags, x0
rem x17, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x18, x14, x16
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x17, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x17, x16, x16
fence.tso
fence.i
fltq.d x20, f17, f14
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhu x15, x13, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srai x13, 22
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fence.i
c.addw x13, x15
c.lui x16, 0xffff6
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f17, f17, f17, f15, rne
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
mul x13, x13, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli x17, x20, 6
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x13, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f18, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919066
lwu x15, 4(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x19, 0x1
csrrwi x19, mscratch, 1
fnmadd.s f16, f19, f13, f17, rtz
csrrs x19, fflags, x0
fleq.d x15, f14, f15
csrrs x19, fflags, x0
divuw x18, x13, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x18, x13, x18
fence.i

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