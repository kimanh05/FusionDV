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
li x13, 0x344675441724d60d
li x14, 0x81654c3f52dfafe6
li x15, 0xbc8f3cd40b7ad59f
li x16, 0x6b95ce29f9f3caac
li x17, 0x13424599ce6cc35c
li x18, 0x9c3add5acd975fe4
li x19, 0xd72f59b11a1f9b6f
li x20, 0x3cb55ce0ff433730
li x8, 0x4cec523682fef3d8
fmv.d.x f13, x8
li x8, 0xe5414d99b484479
fmv.d.x f14, x8
li x8, 0x77c9d045cc4eb307
fmv.d.x f15, x8
li x8, 0x634989ac588e0561
fmv.d.x f16, x8
li x8, 0x7427dd462a4057ea
fmv.d.x f17, x8
li x8, 0xeada847af08f0f2b
fmv.d.x f18, x8
li x8, 0xba62d2ed553a0778
fmv.d.x f19, x8
li x8, 0xb905fda4d7b85622
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe48765474faaa2f
sd x10, 0(x9)
li x10, 0xa7a1f531468e0c89
sd x10, 8(x9)
li x10, 0xbf15b1e5db0c2c3b
sd x10, 16(x9)
li x10, 0x53a3beec442b985
sd x10, 24(x9)
li x10, 0x9eb864744a29b997
sd x10, 32(x9)
li x10, 0xcb4c1077b501af95
sd x10, 40(x9)
li x10, 0x4b06f34fe06e144f
sd x10, 48(x9)
li x10, 0x4730d1f0becc74ab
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
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x18, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
sub x17, x16, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 1
feq.s x13, f17, f14
csrrs x18, fflags, x0
divw x17, x14, x16
li x9, 2415919068
lb x15, 16(x9)
fsgnj.s f15, f15, f16
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x17, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x18, 12
fence.i
c.sub x15, x13
divw x14, x16, x20
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 7(x10)
fmv.x.w x19, f14
csrrs x19, fflags, x0
fmv.w.x f19, x19
csrrs x18, fflags, x0
li x9, 2415919045
c.sw x15, 16(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x13, x15, 41
fltq.d x20, f16, f15
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
add x13, x17, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x20, x14
remu x16, x16, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f16, f13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x20, f13, f18
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x18, x15, 61
fminm.s f17, f17, f15
csrrs x17, fflags, x0
li x2, 2415919062
c.ldsp x15, 0(sp)
fadd.s f13, f14, f19, rdn
csrrs x13, fflags, x0
csrrci x17, time, 14
and x14, x14, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x13, x18
fence.i
fence.i
fence.i
fence.i
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 14(x8)
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 13(x8)
csrrs x17, fflags, x0
csrrwi x18, time, 21
csrrwi x18, fflags, 14
fleq.s x20, f18, f20
csrrs x18, fflags, x0
fli.d f14, 1.75
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x18, x15, -770
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x20, dyn
csrrs x13, fflags, x0
c.mv x15, x18
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 12(sp)
divw x18, x19, x20
remu x14, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
subw x13, x17, x19
remuw x19, x16, x18
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x12)
fcvt.s.w f16, x19, rne
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.d.x f13, x18
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x20, x18, x15
li x9, 2415919034
ld x14, 16(x9)
sll x15, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
fle.d x13, f18, f18
csrrs x19, fflags, x0
fmaxm.d f19, f16, f17
csrrs x13, fflags, x0
fence.i
c.slli x19, 34
flt.d x13, f20, f15
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.s f16, f18, f19
csrrs x19, fflags, x0
fence.i
fcvt.l.s x17, f15, rmm
csrrs x16, fflags, x0
c.ebreak
fmadd.s f14, f13, f20, f16, rne
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, dyn
csrrs x20, fflags, x0
fmsub.d f19, f19, f17, f18, rtz
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
srlw x16, x18, x15
li x10, 2415919041
fsd f15, 14(x10)
csrrs x14, fflags, x0
fence.i
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulw x15, x14, x16
csrrsi x19, mscratch, 20
c.addi x17, 22
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f19, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, dyn
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 31
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 0(sp)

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