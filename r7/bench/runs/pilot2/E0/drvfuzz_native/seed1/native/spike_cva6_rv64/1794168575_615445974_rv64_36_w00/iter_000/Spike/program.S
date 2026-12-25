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
li x13, 0x63507e86226e02c5
li x14, 0x82e520d7e59f5150
li x15, 0xf9bbd330a22e520
li x16, 0xe774c2f21554f4cf
li x17, 0x26fb3cb271dddbff
li x18, 0x4dc26cdfadc190ee
li x19, 0x69c9553566ef8a2
li x20, 0x4bdc3a415c3d563d
li x8, 0x43a27227e7bc56a0
fmv.d.x f13, x8
li x8, 0x34be0361639f8a31
fmv.d.x f14, x8
li x8, 0xd587c1f6013ae160
fmv.d.x f15, x8
li x8, 0x876c50e1c55540e8
fmv.d.x f16, x8
li x8, 0x466c203c09515e29
fmv.d.x f17, x8
li x8, 0x8cf4a23f9b5e2bf4
fmv.d.x f18, x8
li x8, 0x4763c7588472c439
fmv.d.x f19, x8
li x8, 0x11a19923eb59b309
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6326ec3c50b263b7
sd x10, 0(x9)
li x10, 0x5b310427ce9383f6
sd x10, 8(x9)
li x10, 0x21ed30bfc258de28
sd x10, 16(x9)
li x10, 0x746ed36ce278c127
sd x10, 24(x9)
li x10, 0xbfa1b388d8a4b10d
sd x10, 32(x9)
li x10, 0xf6a923b4c3e165c5
sd x10, 40(x9)
li x10, 0xdac9157a9231c1a7
sd x10, 48(x9)
li x10, 0x3fedee3f24dc1f1f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
divuw x14, x14, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x13, rmm
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x16, x20
fence.i
or x15, x14, x16
li x2, 2415919052
c.sdsp x15, 16(sp)
fmv.x.w x13, f13
csrrs x14, fflags, x0
li x8, 2415919051
lhu x19, 5(x8)
remu x15, x20, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
subw x17, x15, x20
remw x14, x19, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -16
c.subw x13, x13
divu x19, x19, x15
fsqrt.d f16, f14, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f16, f20, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.sub x14, x14
fmsub.s f15, f16, f14, f17, dyn
csrrs x18, fflags, x0
fmaxm.d f13, f18, f20
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, -17
fcvt.d.s f13, f20
csrrs x20, fflags, x0
mulhu x19, x15, x16
fence.i
li x10, 2415919072
lw x15, 13(x10)
c.lui x15, 0x1e
fcvt.l.s x20, f13, rdn
csrrs x13, fflags, x0
fmadd.d f14, f20, f14, f15, rmm
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x19
c.ebreak
fcvt.s.wu f14, x13, rmm
csrrs x20, fflags, x0
fcvt.lu.d x13, f17, rup
csrrs x16, fflags, x0
fence.i
li x9, 2415919068
c.sw x14, 0(x9)
c.addi16sp sp, 16
fmadd.d f14, f13, f19, f16, dyn
csrrs x18, fflags, x0
fminm.s f18, f14, f15
csrrs x14, fflags, x0
fcvt.w.d x13, f15, dyn
csrrs x15, fflags, x0
fle.s x18, f14, f18
csrrs x14, fflags, x0
c.and x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f16, f13, f16
csrrs x15, fflags, x0
fcvt.l.d x20, f16, rmm
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.w f19, x18
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x16, rdn
csrrs x15, fflags, x0
fadd.d f14, f20, f15, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fltq.s x16, f16, f19
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mul x20, x17, x20
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 10(x8)
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli x17, x13, 36
fminm.d f19, f14, f18
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, -1252
fclass.d x18, f13
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x17, 16384
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x17, x17, -436
fence.i
c.nop
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srl x20, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x2, 2415919051
c.ldsp x18, 16(sp)
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 10(x8)
li x8, 2415919070
c.lw x14, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2180684251977833290
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch1, x15
fmv.w.x f18, x15
csrrs x19, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x13, x16
c.ebreak
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x16
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 15(x10)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x15, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fsgnjn.d f16, f20, f14
csrrs x15, fflags, x0
remw x18, x14, x13
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x20, -1564
fsgnjx.s f17, f17, f18
csrrs x17, fflags, x0
feq.s x13, f13, f13
csrrs x18, fflags, x0
fence.i
fmaxm.s f19, f14, f19
csrrs x17, fflags, x0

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