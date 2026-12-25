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
li x13, 0x40b5482ad72eae77
li x14, 0xd472ce874a8f2943
li x15, 0xbbe76c38a49b8b7d
li x16, 0x488c6b8da8e9f40
li x17, 0x68ce0cbe1b578444
li x18, 0x5d8762a2b657cbd9
li x19, 0x1e1837b6684b6858
li x20, 0x413cc67d507ebc30
li x8, 0xc23d530cc0a387d6
fmv.d.x f13, x8
li x8, 0xb92f4ec44c5c073
fmv.d.x f14, x8
li x8, 0x244b0b42fd786c60
fmv.d.x f15, x8
li x8, 0xdeb69294902ded19
fmv.d.x f16, x8
li x8, 0x405e7c9082fa4fc
fmv.d.x f17, x8
li x8, 0xaa47b745f1face80
fmv.d.x f18, x8
li x8, 0x5af18ae6c741168f
fmv.d.x f19, x8
li x8, 0xf673f038017e434f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc118f027b3cb9b66
sd x10, 0(x9)
li x10, 0xbebb5a4930342a0d
sd x10, 8(x9)
li x10, 0xbbe11f70355c4d55
sd x10, 16(x9)
li x10, 0x5cded2dabdfcd27d
sd x10, 24(x9)
li x10, 0x51413a28d5a33390
sd x10, 32(x9)
li x10, 0x2646a4a83d3328d9
sd x10, 40(x9)
li x10, 0x6b0e25d933f782f6
sd x10, 48(x9)
li x10, 0xf77744f551febd82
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
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f15, f17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x15
fle.d x18, f18, f14
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x15, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
sltu x20, x18, x19
c.li x15, 8
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 8(sp)
mulw x18, x20, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sllw x16, x19, x15
fmul.s f14, f18, f18, dyn
csrrs x15, fflags, x0
fleq.s x17, f20, f15
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
add x20, x16, x20
fsgnjx.d f17, f14, f17
csrrs x16, fflags, x0
srliw x14, x13, 27
slti x20, x17, -534
fmin.d f19, f14, f18
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.d f17, f15, f20
csrrs x16, fflags, x0
fence.i
ori x13, x13, -1780
sllw x13, x16, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 2(x8)
csrrs x13, fflags, x0
c.xor x14, x13
fmaxm.s f14, f15, f13
csrrs x19, fflags, x0
div x14, x18, x16
c.addw x13, x13
c.slli x13, 50
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.d x20, f15
csrrs x17, fflags, x0
c.lui x14, 0x11
csrrwi x14, dcsr, 21
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f16, f17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f17, 0x1.0p-4
csrrs x20, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 8(x11)
fence.i
slliw x17, x19, 25
divu x15, x17, x17
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919062
c.sw x13, 16(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x14
fmax.d f16, f19, f19
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x19, 12
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x20
fcvt.d.wu f20, x19
csrrs x19, fflags, x0
addw x16, x15, x13
froundnx.s f17, f19, rtz
csrrs x19, fflags, x0
fcvt.s.d f18, f19, rmm
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x16
fcvt.d.l f14, x14, rup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x16, f15, f19
csrrs x13, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 9(x8)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919046
c.lwsp x13, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919046
sb x18, 2(x8)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x11)
mulhsu x20, x17, x13
fminm.s f13, f17, f18
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f16, f15, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x16
fence.i
c.sub x14, x14
fence.i
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 5(x11)
sltiu x20, x16, -2032
fence orw, o
fence.i
c.nop
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -2579015853593807378 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -1216915455781135886 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f16, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.w f13, x17, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.s f20, f15, f19, f19, rne
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f15, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919037
c.lwsp x18, 8(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x19, fflags, x0
mul x14, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fcvt.l.s x18, f16, dyn
csrrs x16, fflags, x0
li x14, 39476552561453484
li x14, 1 # SDModel boundary_value: integer boundary operand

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