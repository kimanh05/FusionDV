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
li x13, 0xe6b6d661a9e06396
li x14, 0x122cb523986b8934
li x15, 0x192f192433f216e4
li x16, 0x2fc1ad45593db503
li x17, 0x51bc0b64004af300
li x18, 0x89bdd7741039b0e
li x19, 0x3af7b36f373f579
li x20, 0xcd2cf00136aa9e72
li x8, 0xf698cc1a341746c6
fmv.d.x f13, x8
li x8, 0x823c1532da6fef99
fmv.d.x f14, x8
li x8, 0x3ff0e558bc58195
fmv.d.x f15, x8
li x8, 0xc20eed1ea16475e7
fmv.d.x f16, x8
li x8, 0xe0f3013d586dd67b
fmv.d.x f17, x8
li x8, 0x2ba87db6336b5109
fmv.d.x f18, x8
li x8, 0x2ce3aba6999e3f7a
fmv.d.x f19, x8
li x8, 0xbf3b90928a4037ce
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xaa9bfc1e3925d0b3
sd x10, 0(x9)
li x10, 0xaf603f27adc4e53e
sd x10, 8(x9)
li x10, 0x790accfa60a0cce1
sd x10, 16(x9)
li x10, 0x92b0a13a587bdd86
sd x10, 24(x9)
li x10, 0x9362f5c73abf03fc
sd x10, 32(x9)
li x10, 0xf39e54aa43c5f9d5
sd x10, 40(x9)
li x10, 0x60f2ab8a643cdb2a
sd x10, 48(x9)
li x10, 0xe9aa96d87c716fe3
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
srai x16, x19, 5
li x2, 2415919043
c.sdsp x13, 0(sp)
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x19, x20, -1989
remu x18, x19, x14
fmsub.s f16, f15, f19, f17, dyn
csrrs x20, fflags, x0
fsub.s f18, f14, f14, rup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x17, x17, x13
c.add x16, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x19, x18
fsgnjn.s f17, f14, f20
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x17, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 19
li x11, 2415919032
ld x15, 13(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -6507726577438232182 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x18
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f19, f13, f20
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x14, x17
fence.i
li x12, 2415919066
flw f16, 0(x12)
csrrs x20, fflags, x0
fsgnjn.s f18, f14, f19
csrrs x20, fflags, x0
fli.d f13, 128.0
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 8(x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x10)
c.mv x13, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x20, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 30
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x19, x18, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, rtz
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f18, f16, f20, f20, rtz
csrrs x14, fflags, x0
li x2, 2415919060
c.sdsp x16, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f15, f17, f19
csrrs x14, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 12(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x19, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
srli x16, x20, 63
feq.s x19, f19, f14
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
fence.i
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 5(x9)
fence.i
feq.d x17, f15, f16
csrrs x18, fflags, x0
li x10, 2415919064
sd x13, 9(x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x16
feq.d x14, f18, f20
csrrs x16, fflags, x0
fnmsub.s f15, f13, f14, f16, rne
csrrs x19, fflags, x0
fence.i
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 15(x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fmv.x.d x19, f17
csrrs x15, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 9(x12)
fnmadd.s f15, f19, f15, f13, dyn
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919069
c.lw x13, 4(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 924839933 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1986053665 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addw x13, x14
li x9, 2415919069
c.lw x14, 16(x9)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x14, x20
fli.d f16, 1.0
csrrs x20, fflags, x0
c.slli x14, 5
c.srli x15, 29
fmv.d.x f13, x16
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x20, 25
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x10)
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
sraiw x17, x20, 19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x18, 12
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x19, x14, x15
froundnx.d f14, f16, rtz
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x14, x15, -264
fli.d f20, 0.625
csrrs x17, fflags, x0
fence.i
divw x14, x16, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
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