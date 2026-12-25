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
li x13, 0x6324e0da00d1bd4c
li x14, 0x362de8b78c5b51b0
li x15, 0x3413f717ce03b3b1
li x16, 0x819548979a659a80
li x17, 0x837a5271c4b50b35
li x18, 0x784eef3b2b5c59b4
li x19, 0x3375e13e7b6f3d5c
li x20, 0xac5c2eac14263b37
li x8, 0xa580b9b0d3c7f6a7
fmv.d.x f13, x8
li x8, 0xd9dc8aa7034cbe95
fmv.d.x f14, x8
li x8, 0xeb97dd9c0ecaa7f3
fmv.d.x f15, x8
li x8, 0xde897efea9a600a1
fmv.d.x f16, x8
li x8, 0x5a35a47df1ac4bd8
fmv.d.x f17, x8
li x8, 0x205b4a81bbf41868
fmv.d.x f18, x8
li x8, 0xffe55e816bee5911
fmv.d.x f19, x8
li x8, 0x7de38bc40b3a5f9e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x80bed618681da5f2
sd x10, 0(x9)
li x10, 0xe54ecaa37b57ac71
sd x10, 8(x9)
li x10, 0x7e57e6587636fbc1
sd x10, 16(x9)
li x10, 0x49ca7ecf52c35aee
sd x10, 24(x9)
li x10, 0xa3a745b97acda27
sd x10, 32(x9)
li x10, 0x9075728d9437125a
sd x10, 40(x9)
li x10, 0x39d68a7fbafff169
sd x10, 48(x9)
li x10, 0x20f3891f08d9a2db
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
fmaxm.d f17, f17, f13
csrrs x15, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x13
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
flt.d x20, f16, f18
csrrs x17, fflags, x0
fadd.s f18, f15, f19, rne
csrrs x15, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, 21
li x15, 0 # SDModel boundary_value: integer boundary operand
and x13, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f15, f17, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x18, x20, 1813
c.addw x15, x14
fence.i
srl x19, x14, x19
remw x18, x19, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
ori x20, x15, 1459
fcvt.s.wu f18, x19, dyn
csrrs x14, fflags, x0
fnmadd.s f16, f14, f17, f19, rmm
csrrs x16, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x11, 2415919036
sh x16, 11(x11)
fsub.d f19, f16, f17, rtz
csrrs x20, fflags, x0
c.addw x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x15, f19, f20
csrrs x18, fflags, x0
fli.s f20, 0.625
csrrs x16, fflags, x0
c.and x13, x14
c.add x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
remuw x14, x16, x20
c.ebreak
fmsub.d f19, f16, f16, f18, dyn
csrrs x18, fflags, x0
fltq.d x20, f17, f18
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhu x13, x17, x20
fcvt.w.s x14, f14, dyn
csrrs x16, fflags, x0
mulhu x19, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.s x20, f19
csrrs x15, fflags, x0
divuw x17, x20, x14
divu x17, x19, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sll x17, x14, x19
fcvt.s.wu f16, x13, rup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x18, x16, 26
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x19, x20, 825
li x18, 1 # SDModel boundary_value: integer boundary operand
ori x18, x18, -1759
fmv.w.x f14, x16
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
fcvt.lu.d x17, f19, dyn
csrrs x17, fflags, x0
fmul.d f19, f14, f20, dyn
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sll x20, x15, x17
fcvt.s.d f19, f16, rtz
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addi x15, x17, 39
c.addi16sp sp, 16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, dyn
csrrs x20, fflags, x0
fli.d f15, 1.75
csrrs x13, fflags, x0
fsgnjn.s f15, f18, f13
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f19, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fsqrt.d f16, f16, dyn
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x15, x19
fence.i
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x18, x18
fltq.d x17, f13, f16
csrrs x15, fflags, x0
fnmadd.s f20, f15, f19, f16, dyn
csrrs x14, fflags, x0
li x20, 8133578208390375942
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x19, instret, x20
fli.d f15, 0x1.0p-8
csrrs x14, fflags, x0
fence.i
fence.i
fdiv.d f17, f15, f15, rmm
csrrs x19, fflags, x0
srl x17, x13, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f17, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x13, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x18, x18, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 0(sp)
fmul.d f19, f19, f20, rtz
csrrs x14, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 2(x8)
fminm.s f17, f18, f16
csrrs x13, fflags, x0
c.addw x15, x13
rem x17, x20, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2459844275 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup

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