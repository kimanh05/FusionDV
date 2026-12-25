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
li x13, 0xd0c4e0e4d411c762
li x14, 0x9bd6d24c160b3677
li x15, 0x1addf74f8306e6be
li x16, 0x4f25537dce9bbdd2
li x17, 0x629cee207f748892
li x18, 0xe48fb7cc23244054
li x19, 0x90385a889a9d04e9
li x20, 0xccab65cbd79cbc3d
li x8, 0x5baa1bd66b17a18a
fmv.d.x f13, x8
li x8, 0x9282a38e89eec96d
fmv.d.x f14, x8
li x8, 0x920b8e769ebd1843
fmv.d.x f15, x8
li x8, 0x46eb303e56ef144c
fmv.d.x f16, x8
li x8, 0x8bcfc97442b874ab
fmv.d.x f17, x8
li x8, 0x1d193be440d4969b
fmv.d.x f18, x8
li x8, 0xe5e09d498c7b813a
fmv.d.x f19, x8
li x8, 0x84b1324a1ca7346d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xca01a85e5b8b8457
sd x10, 0(x9)
li x10, 0x44ab4d466305bff6
sd x10, 8(x9)
li x10, 0xb291f10435e5b325
sd x10, 16(x9)
li x10, 0x411405c244b4ca40
sd x10, 24(x9)
li x10, 0x577ea1fe3d2ef2db
sd x10, 32(x9)
li x10, 0x85e32c60dd0826f3
sd x10, 40(x9)
li x10, 0x38c6b91355575ef
sd x10, 48(x9)
li x10, 0xe516092380a4768e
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
fmaxm.d f18, f18, f19
csrrs x13, fflags, x0
fcvt.s.lu f16, x18, rdn
csrrs x13, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919065
flw f19, 0(x8)
csrrs x19, fflags, x0
csrrwi x19, dpc, 29
csrrsi x18, cycle, 17
fcvt.s.lu f18, x15, rup
csrrs x17, fflags, x0
srai x13, x20, 19
fadd.s f17, f16, f13, rne
csrrs x20, fflags, x0
mul x15, x20, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 26
fmul.d f16, f20, f16, rmm
csrrs x18, fflags, x0
fcvt.s.lu f20, x13, rtz
csrrs x15, fflags, x0
addiw x18, x16, -317
li x9, 2415919036
flw f17, 9(x9)
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919049
fld f17, 6(x11)
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 43
fence.i
divw x15, x17, x18
fmax.s f17, f16, f16
csrrs x17, fflags, x0
sll x14, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
sltiu x16, x14, 919
remu x17, x13, x19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x13, x19
remu x16, x14, x16
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli x16, x13, 10
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x13, x17, 22
li x18, 24
csrrw x15, fflags, x18
c.lui x16, 0x1
divuw x17, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulh x18, x16, x14
fnmsub.d f18, f18, f18, f13, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x13, x20
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x9)
divu x17, x13, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fence.i
fnmsub.d f17, f16, f14, f16, rup
csrrs x20, fflags, x0
li x9, 2415919032
c.lw x15, 4(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.s f19, f16, rup
csrrs x14, fflags, x0
fence.i
fleq.d x20, f18, f18
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sra x19, x18, x19
fence.i
fltq.d x15, f17, f13
csrrs x13, fflags, x0
fcvt.s.l f18, x19, rmm
csrrs x14, fflags, x0
andi x20, x20, -354
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x20, x14, x16
li x9, 2415919066
lb x13, 12(x9)
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x18, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.tso
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
c.mv x20, x17
sltu x15, x19, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x18, -2
mulhsu x19, x16, x18
flt.d x15, f20, f18
csrrs x14, fflags, x0
divuw x17, x16, x18
fence iow, orw
fcvt.w.s x18, f19, dyn
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fadd.s f18, f18, f20, rup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919056
c.sdsp x14, 8(sp)
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x20, x14
fmadd.d f13, f19, f16, f20, dyn
csrrs x14, fflags, x0
froundnx.s f18, f13, dyn
csrrs x15, fflags, x0
li x10, 2415919067
fld f20, 1(x10)
csrrs x16, fflags, x0
fmv.d.x f16, x15
csrrs x18, fflags, x0
fence.i
c.or x14, x15
c.srli x14, 14
srl x19, x15, x16
fcvt.d.s f16, f20
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.l.d x16, f18, rmm
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x16, x17, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x20, x20, x19
fli.s f18, 0x1.0p-16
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