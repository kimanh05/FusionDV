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
li x13, 0xaa4214c01073d81d
li x14, 0x70c1d91133fe4ce5
li x15, 0x9fb5feffda961e92
li x16, 0x76d39244b762293d
li x17, 0xe508ef326e150e60
li x18, 0x58550db3f9280f82
li x19, 0xc211013be8d87523
li x20, 0x7fcfb011821e005c
li x8, 0x6388b4b4a37f38a2
fmv.d.x f13, x8
li x8, 0x82eb3cdddd0702d0
fmv.d.x f14, x8
li x8, 0xe4145a209266daee
fmv.d.x f15, x8
li x8, 0x8dfd08549ff8cd86
fmv.d.x f16, x8
li x8, 0x875667be808f1420
fmv.d.x f17, x8
li x8, 0xad860deb71ce54d6
fmv.d.x f18, x8
li x8, 0xddc545368b0dca93
fmv.d.x f19, x8
li x8, 0x8d084bbca329a1d1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9b4e26660846754
sd x10, 0(x9)
li x10, 0x43f3ad20a39aae47
sd x10, 8(x9)
li x10, 0xfda2a7d56ac14535
sd x10, 16(x9)
li x10, 0x6533c4ed96f45152
sd x10, 24(x9)
li x10, 0x892ed99254cd0f1c
sd x10, 32(x9)
li x10, 0xcf168d9ff1843033
sd x10, 40(x9)
li x10, 0x8d269ef37fd303b8
sd x10, 48(x9)
li x10, 0x4bc9b14ba761d55c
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x19
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 3(x9)
fence.i
li x2, 2415919060
c.sdsp x19, 8(sp)
fmul.d f19, f15, f14, rup
csrrs x13, fflags, x0
fsgnjn.d f16, f17, f18
csrrs x19, fflags, x0
fcvt.s.d f15, f20, rtz
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
fmaxm.s f18, f14, f14
csrrs x16, fflags, x0
li x12, 2415919050
sb x20, 8(x12)
fcvt.lu.d x18, f13, dyn
csrrs x14, fflags, x0
fltq.d x17, f16, f20
csrrs x16, fflags, x0
fmul.s f17, f15, f17, rdn
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
fli.s f20, 1.75
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, 1264
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x20, x18
fmv.x.d x18, f18
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fle.s x15, f19, f18
csrrs x15, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 11(x9)
fltq.d x18, f18, f15
csrrs x15, fflags, x0
c.addi16sp sp, 16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x17, x19, x17
srl x14, x20, x20
c.nop
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x19, x13
sub x13, x20, x20
sltiu x17, x16, -1003
sltu x15, x18, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f16, f13, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x16
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x12)
fcvt.s.wu f16, x13, rtz
csrrs x20, fflags, x0
fence.i
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x15, x20, 22
fcvt.s.lu f20, x16, rtz
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x18, rne
csrrs x18, fflags, x0
mulh x14, x19, x16
csrrwi x19, time, 20
divu x18, x19, x15
li x10, 2415919054
sb x20, 15(x10)
fence.i
li x9, 2415919057
lh x17, 5(x9)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f18, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919044
c.sw x13, 12(x12)
fcvt.s.wu f14, x18, rup
csrrs x15, fflags, x0
c.lui x13, 0xfffe2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919066
lb x16, 5(x10)
fnmsub.d f16, f17, f15, f20, dyn
csrrs x20, fflags, x0
slli x17, x16, 22
fcvt.w.s x19, f14, rne
csrrs x13, fflags, x0
fence.tso
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 16(x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, rup
csrrs x15, fflags, x0
fcvt.d.wu f16, x16
csrrs x20, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, rtz
csrrs x17, fflags, x0
fli.s f13, 65536.0
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x20
fnmsub.d f16, f19, f14, f14, dyn
csrrs x16, fflags, x0
fcvt.wu.s x16, f13, dyn
csrrs x14, fflags, x0
c.nop
mulh x14, x15, x14
mulhsu x14, x17, x15
c.ebreak
fence.i
fmv.x.w x15, f17
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2936348455 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4266062506 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 12(x10)
csrrs x18, fflags, x0
li x9, 2415919041
sd x17, 16(x9)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919052
flw f13, 8(x12)
csrrs x16, fflags, x0
fminm.s f20, f14, f15
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x16, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addi x19, 25
sraw x19, x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4655885324758263243 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3067791491454327370 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x18, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
addiw x15, x20, 1903
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x16
fence.i
c.andi x14, 7
fence.i
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup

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