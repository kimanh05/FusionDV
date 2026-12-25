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
li x13, 0x6867125146c26e6
li x14, 0x3843623340de4b2d
li x15, 0x85af12c2d0b133db
li x16, 0x224d732eee2fdc46
li x17, 0x7ec923aae43a430a
li x18, 0xed3e52321f28127b
li x19, 0x2ce22bdba08ed800
li x20, 0xfeb4cbe22a750bdb
li x8, 0x5252ff2306f0b18a
fmv.d.x f13, x8
li x8, 0xf450b3d295829220
fmv.d.x f14, x8
li x8, 0x9f5abe855f0477a1
fmv.d.x f15, x8
li x8, 0x9ff20225976659be
fmv.d.x f16, x8
li x8, 0xab11472266a0da21
fmv.d.x f17, x8
li x8, 0xc910c39ac2583e4
fmv.d.x f18, x8
li x8, 0x768af31e7a7e2aa4
fmv.d.x f19, x8
li x8, 0x547c7bf05e6fcf81
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc0b778d2c9959803
sd x10, 0(x9)
li x10, 0x652531c8fd457f12
sd x10, 8(x9)
li x10, 0xa35c3b1a7dff7d3a
sd x10, 16(x9)
li x10, 0xa9a1b8373af541a8
sd x10, 24(x9)
li x10, 0x73044e8156aa7799
sd x10, 32(x9)
li x10, 0x73725bc4c1068ee4
sd x10, 40(x9)
li x10, 0x2d74c0749c734c42
sd x10, 48(x9)
li x10, 0xa8d67e9d62f0ec50
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x16, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
srai x16, x19, 4
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 12(x11)
fence.i
c.nop
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x14, rdn
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sll x17, x16, x15
remu x13, x15, x19
fence.i
fdiv.d f20, f19, f16, dyn
csrrs x14, fflags, x0
c.subw x13, x15
c.srli x14, 28
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 6(x10)
c.sub x15, x15
li x2, 2415919036
c.swsp x15, 12(sp)
c.srli x15, 63
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulh x15, x16, x14
divuw x18, x19, x14
fcvt.s.l f18, x14, rne
csrrs x17, fflags, x0
li x8, 2415919049
lbu x18, 9(x8)
divu x18, x19, x18
c.sub x15, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slt x19, x16, x15
fcvt.wu.s x17, f14, dyn
csrrs x16, fflags, x0
li x19, -8842979733811361782
csrrs x20, instret, x19
fmul.s f13, f19, f16, rmm
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x17
csrrs x15, fflags, x0
fcvt.wu.d x20, f19, rup
csrrs x15, fflags, x0
rem x15, x14, x16
fltq.d x16, f18, f14
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, dyn
csrrs x13, fflags, x0
fmin.d f17, f17, f16
csrrs x17, fflags, x0
fence.i
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.add x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
mulhu x14, x20, x18
fence.i
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 5(x12)
c.mv x18, x16
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x18, x13
fmax.d f18, f17, f15
csrrs x15, fflags, x0
fsgnjx.s f18, f13, f18
csrrs x14, fflags, x0
remw x15, x18, x14
froundnx.s f17, f13, rup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
divu x15, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
froundnx.s f16, f15, rdn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1748752822 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 6(x9)
csrrs x13, fflags, x0
fleq.s x20, f17, f19
csrrs x18, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addi x17, -12
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f15, f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x17, x16, x14
srlw x19, x16, x13
fli.d f20, 1.0
csrrs x18, fflags, x0
fltq.d x14, f18, f15
csrrs x18, fflags, x0
csrrsi x18, mtval2, 11
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
divuw x20, x16, x15
srliw x20, x14, 21
fsub.d f13, f18, f14, rtz
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x18, x20
c.and x14, x15
c.addi16sp sp, 16
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, rup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srl x20, x15, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x14, x14, 1676
c.add x17, x13
feq.s x18, f15, f14
csrrs x20, fflags, x0
and x15, x15, x20
fence.i
c.lui x18, 0x19
srlw x19, x19, x13
lui x14, 143360
froundnx.s f20, f17, dyn
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sraw x20, x15, x19
fleq.d x15, f14, f16
csrrs x17, fflags, x0
fcvt.s.d f13, f15, dyn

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