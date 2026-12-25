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
li x13, 0xf4112593c6ed6b8b
li x14, 0x264d09f5390bb6c5
li x15, 0xfa0589733c64d7af
li x16, 0x7d8b3d26846d730
li x17, 0xc0dc60e0e2856ba5
li x18, 0xf1177b090f07b4be
li x19, 0x88eeb1a8a5696c7f
li x20, 0x91d89bff6039145c
li x8, 0xe8104209b5ff1286
fmv.d.x f13, x8
li x8, 0x56bd1ba725ae0a7a
fmv.d.x f14, x8
li x8, 0xfa6d01d35e75cfc5
fmv.d.x f15, x8
li x8, 0x99acdd0663ee11ac
fmv.d.x f16, x8
li x8, 0x5d60e858135113ba
fmv.d.x f17, x8
li x8, 0xf4f92635c69e8f99
fmv.d.x f18, x8
li x8, 0x4dca07dfcdb3602d
fmv.d.x f19, x8
li x8, 0x89892917a1f270c7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x17c1cc450722888c
sd x10, 0(x9)
li x10, 0xff0043bd9c36cf2d
sd x10, 8(x9)
li x10, 0xf50ab3c5ab62ce6e
sd x10, 16(x9)
li x10, 0x284f79309cb86ddc
sd x10, 24(x9)
li x10, 0xe967525ff4af385b
sd x10, 32(x9)
li x10, 0x84e8cf33f9216509
sd x10, 40(x9)
li x10, 0xd56a5c7bf29b67a5
sd x10, 48(x9)
li x10, 0x3c7668e69d1a6188
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
srl x20, x19, x14
fnmsub.d f17, f17, f15, f15, dyn
csrrs x18, fflags, x0
srliw x16, x19, 23
fence.i
fadd.s f17, f17, f15, dyn
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, -8
c.ebreak
remw x14, x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fminm.s f14, f14, f16
csrrs x19, fflags, x0
addi x14, x18, 982
li x13, -492654025332921450
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x13, dscratch0, x13
li x18, -4205818812457672646
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrw x13, instret, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 9(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.s f14, f16, f17
csrrs x14, fflags, x0
div x14, x15, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x14
froundnx.s f13, f15, dyn
csrrs x20, fflags, x0
csrrwi x13, frm, 21
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x13, x13
csrrci x19, time, 8
fminm.d f17, f19, f15
csrrs x19, fflags, x0
fcvt.wu.d x19, f17, rmm
csrrs x14, fflags, x0
mulh x19, x20, x13
li x8, 2415919063
lh x14, 13(x8)
fcvt.lu.s x16, f20, rup
csrrs x16, fflags, x0
fminm.d f18, f16, f18
csrrs x19, fflags, x0
fcvt.d.w f17, x19
csrrs x13, fflags, x0
fence.i
divuw x13, x13, x17
c.lui x18, 0xf
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f15, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
srai x18, x18, 59
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x13, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x13, x19, 650
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
fcvt.s.d f14, f14, rne
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srliw x19, x16, 15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
xori x16, x13, -1933
fsqrt.d f14, f19, dyn
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
c.xor x15, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x20, rdn
csrrs x15, fflags, x0
addi x18, x17, -93
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2592201720 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2135303082 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f14, f16, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.xor x13, x15
li x12, 2415919051
fsw f20, 16(x12)
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x13
fence.i
c.addi x15, -2
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x18, x14, -1446
fcvt.l.s x20, f16, rup
csrrs x14, fflags, x0
fence.i
c.addi16sp sp, 16
li x8, 2415919044
lw x16, 9(x8)
fence.i
fmv.d.x f15, x15
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x18, f16, f19
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x20, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhsu x13, x14, x19
c.mv x16, x17
fcvtmod.w.d x13, f18, rtz
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, -18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x15
csrrs x19, fflags, x0
c.addiw x16, -27
fsgnj.s f17, f20, f15
csrrs x14, fflags, x0
divuw x16, x18, x19
fcvtmod.w.d x14, f16, rtz
csrrs x17, fflags, x0
fnmadd.s f15, f13, f16, f13, rne
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.d f15, f17, f15, f19, dyn
csrrs x17, fflags, x0
divw x13, x15, x15
fence.i
fmv.x.d x18, f13
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f14, f16, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f13, f18, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f16, f19, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraiw x14, x18, 13
fence.i
fence.i
mulhu x17, x16, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x14
divu x18, x17, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1545397330 # Pseudo instruction for data-sensitive setup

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