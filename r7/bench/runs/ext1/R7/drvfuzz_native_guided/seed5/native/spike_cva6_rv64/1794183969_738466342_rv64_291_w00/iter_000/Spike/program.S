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
li x13, 0xf25cb3ee81790a14
li x14, 0x87d26dcd233b4fa3
li x15, 0xa96b03c289401592
li x16, 0x4fca7a148ef3cd5f
li x17, 0x1301d7152a73894b
li x18, 0x3a5b415f3ca069ea
li x19, 0xc641d773902d0829
li x20, 0x4a0a15143b258f53
li x8, 0x421b0c7b9faa15d3
fmv.d.x f13, x8
li x8, 0xd1a4aa78150a0f58
fmv.d.x f14, x8
li x8, 0xdcdda9958db271d1
fmv.d.x f15, x8
li x8, 0xe68f4af15d33caa0
fmv.d.x f16, x8
li x8, 0xc8c421f2e1223802
fmv.d.x f17, x8
li x8, 0xe977974f8e70f5a8
fmv.d.x f18, x8
li x8, 0x54d7b1004bf862ee
fmv.d.x f19, x8
li x8, 0xab993afb849764ae
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x20afdcc963a9017
sd x10, 0(x9)
li x10, 0x2b5f02809780255a
sd x10, 8(x9)
li x10, 0x26484986f41987ff
sd x10, 16(x9)
li x10, 0x97fb93d53e9f746d
sd x10, 24(x9)
li x10, 0x2a3ae675b83608a7
sd x10, 32(x9)
li x10, 0xc6cd5de9eb6e7b15
sd x10, 40(x9)
li x10, 0xa587e16dbc4fdae6
sd x10, 48(x9)
li x10, 0x1ae2cd8a22f83840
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
froundnx.s f19, f15, rdn
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x18
csrrci x14, mscratch, 18
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 7(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x13
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x13, rup
csrrs x18, fflags, x0
mulh x17, x16, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
srli x13, x19, 3
fminm.d f19, f18, f17
csrrs x20, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 4(x12)
csrrs x13, fflags, x0
srliw x16, x20, 28
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -23
fmaxm.s f17, f18, f16
csrrs x16, fflags, x0
c.srai x15, 34
fence.i
slti x13, x13, 18
subw x15, x16, x14
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 2(x11)
csrrs x15, fflags, x0
c.add x13, x17
fence.i
feq.s x18, f13, f13
csrrs x14, fflags, x0
c.ebreak
div x20, x17, x13
fsgnjn.d f18, f16, f13
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
fcvt.d.s f20, f19
csrrs x19, fflags, x0
li x9, 2415919069
sd x17, 9(x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x20, x17, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x19
fence.i
fcvt.s.lu f15, x13, rtz
csrrs x19, fflags, x0
fnmsub.s f14, f17, f14, f14, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1440669306 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2407494265 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f16, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.d f13, f13, f13
csrrs x15, fflags, x0
mulhsu x13, x15, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remu x18, x16, x19
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x16, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x15, -30
fmv.x.d x15, f20
csrrs x16, fflags, x0
li x10, 2415919058
ld x18, 8(x10)
srli x14, x15, 19
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x12)
remuw x17, x20, x17
fnmadd.d f15, f17, f19, f14, dyn
csrrs x14, fflags, x0
xor x14, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
addiw x20, x18, -1103
mulh x14, x14, x16
csrrsi x15, mscratch, 19
c.or x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.w f19, x16, dyn
csrrs x16, fflags, x0
li x15, -6154843349597824815
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x13, mtval2, x15
fcvt.s.w f19, x18, rup
csrrs x15, fflags, x0
fence.i
fsgnjx.d f19, f20, f19
csrrs x18, fflags, x0
c.slli x20, 31
divw x19, x14, x16
feq.s x16, f13, f15
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f15, f20, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x11)
mulh x13, x16, x13
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x9)
fmax.d f13, f17, f20
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
fence.i
flt.d x19, f14, f14
csrrs x20, fflags, x0
fmul.s f18, f17, f13, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -596375724709319652 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 5229863709048214034 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f14, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f20, f20, f20, f18, dyn
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrsi x16, mtval2, 12
fence.i
fence.i
fclass.s x16, f17
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x15, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 3(x9)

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