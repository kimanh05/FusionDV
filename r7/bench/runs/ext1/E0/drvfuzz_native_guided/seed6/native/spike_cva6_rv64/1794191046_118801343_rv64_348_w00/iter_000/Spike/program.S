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
li x13, 0xb6d69601957ed1b8
li x14, 0x86d0fca4df8a2929
li x15, 0xeb50677fa811f6f1
li x16, 0x2396237c11288413
li x17, 0x31b7de34685cf854
li x18, 0xe4af48b66d548a53
li x19, 0xef3a58f240e6d006
li x20, 0x2ef7ca190acfd206
li x8, 0x9e780723b1d5bcfc
fmv.d.x f13, x8
li x8, 0x9d67f4224525c8c2
fmv.d.x f14, x8
li x8, 0xfa147219f5db7a4e
fmv.d.x f15, x8
li x8, 0xdb5fa2f934a91537
fmv.d.x f16, x8
li x8, 0x5c370fe36c3bdf77
fmv.d.x f17, x8
li x8, 0xe4760df90d1027e3
fmv.d.x f18, x8
li x8, 0xec6223e1ff04eca0
fmv.d.x f19, x8
li x8, 0x9eebdf9200e53c2b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1b7cd5505e9bd78a
sd x10, 0(x9)
li x10, 0xd3e023217bb97311
sd x10, 8(x9)
li x10, 0x18cff625bb7f57d2
sd x10, 16(x9)
li x10, 0x2cf073a319fe7332
sd x10, 24(x9)
li x10, 0x43e5a1309aa30614
sd x10, 32(x9)
li x10, 0x459e8cd69ae868b8
sd x10, 40(x9)
li x10, 0xb09dbe42a509c2be
sd x10, 48(x9)
li x10, 0x7edb1f07916d46bf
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
fli.s f18, 0x1.0p-4
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f20, f17, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
slli x17, x20, 52
fnmadd.s f19, f17, f20, f17, dyn
csrrs x18, fflags, x0
fmsub.s f18, f13, f13, f17, rup
csrrs x18, fflags, x0
fleq.s x15, f16, f13
csrrs x16, fflags, x0
fcvt.lu.s x13, f19, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f20, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.lu f20, x16, dyn
csrrs x16, fflags, x0
li x11, 2415919047
c.ld x15, 16(x11)
csrrci x17, dpc, 10
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 3(x9)
fround.s f17, f16, rne
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 19
fdiv.d f16, f18, f14, rup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x15
fence.i
fence.i
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f18, f13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.lui x14, 0x12
mulw x19, x20, x20
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 6(x8)
c.ebreak
li x15, 0 # SDModel boundary_value: integer boundary operand
srl x18, x15, x15
fence.i
li x8, 2415919069
sw x19, 10(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xor x14, x13, x14
c.subw x15, x13
flt.d x17, f19, f15
csrrs x16, fflags, x0
fence.i
fsub.s f17, f14, f13, rne
csrrs x19, fflags, x0
fdiv.d f20, f14, f14, rmm
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, rmm
csrrs x15, fflags, x0
slliw x14, x16, 27
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2372103600879331413
csrrc x19, instret, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 14
srl x19, x17, x18
remu x19, x16, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x20
csrrs x19, fflags, x0
fmax.s f17, f15, f13
csrrs x15, fflags, x0
li x15, 6184088962894669361
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x20, cycle, x15
fence.i
feq.d x19, f14, f14
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, 5
lui x16, 45056
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x8)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x12)
froundnx.d f14, f16, rtz
csrrs x13, fflags, x0
fence.i
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 3(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f13, f17, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
addw x19, x18, x17
c.srli x14, 28
fnmadd.d f19, f18, f18, f14, rmm
csrrs x13, fflags, x0
c.subw x13, x14
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x19, dyn
csrrs x14, fflags, x0
c.lui x13, 0x8
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -8038234585077255377 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -1724623487003422163 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f20, 0x1.0p-7
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x20, x20
fcvt.d.w f20, x20
csrrs x19, fflags, x0
fsgnj.d f17, f14, f16
csrrs x17, fflags, x0
remuw x19, x19, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x19, x18, 24
li x13, 1 # SDModel boundary_value: integer boundary operand
ori x20, x13, 1697
li x8, 2415919065
sd x16, 4(x8)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x18, x18
fli.s f13, 8.0
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2282152485334139317
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x15, mtval2, x20
fleq.s x16, f19, f14
csrrs x13, fflags, x0
mulhu x17, x20, x19
fence.i
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x19, x20
froundnx.s f20, f14, dyn
csrrs x19, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvtmod.w.d x15, f15, rtz
csrrs x14, fflags, x0
fle.s x13, f20, f16
csrrs x16, fflags, x0
li x2, 2415919058
c.lwsp x18, 8(sp)
remw x15, x16, x13
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 16(x12)
divw x15, x15, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
remuw x20, x14, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup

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