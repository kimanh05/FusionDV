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
li x13, 0x2e81bf46813e5336
li x14, 0xc8bb79d4c2131e56
li x15, 0xf28303c98681906
li x16, 0xd96b2b428476fedd
li x17, 0xfba8ce0d21d7b3f
li x18, 0x401c6a363a42abc2
li x19, 0x9b03b785748047d
li x20, 0xabf396e145164451
li x8, 0xfa2f9e1a59274590
fmv.d.x f13, x8
li x8, 0x78a3915f3637364c
fmv.d.x f14, x8
li x8, 0xf4892261050e74
fmv.d.x f15, x8
li x8, 0x38f0429d8589b772
fmv.d.x f16, x8
li x8, 0x1e209678312b94fa
fmv.d.x f17, x8
li x8, 0x6b031e736448669d
fmv.d.x f18, x8
li x8, 0xbb5517cab804d319
fmv.d.x f19, x8
li x8, 0x86931204613ce474
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x90583da868f7050
sd x10, 0(x9)
li x10, 0x851ad459d1f698ed
sd x10, 8(x9)
li x10, 0x470f82826a1cd07
sd x10, 16(x9)
li x10, 0x17b3dc0669260d71
sd x10, 24(x9)
li x10, 0x6273c36cac8e817a
sd x10, 32(x9)
li x10, 0x452c63482108777e
sd x10, 40(x9)
li x10, 0x27475d79c3ae1c74
sd x10, 48(x9)
li x10, 0xd0ea4b6c09d77a4a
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
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xori x17, x14, -1143
fcvt.s.w f18, x15, rtz
csrrs x14, fflags, x0
c.nop
slt x16, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x13, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 0(sp)
fminm.d f18, f15, f14
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x20, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.wu f20, x18, rmm
csrrs x15, fflags, x0
fsub.s f18, f16, f15, dyn
csrrs x17, fflags, x0
csrrsi x17, mtval, 6
srlw x14, x19, x14
remw x16, x18, x17
sllw x20, x13, x16
fleq.d x18, f15, f13
csrrs x18, fflags, x0
fence rw, ow
addw x17, x17, x13
sltu x14, x20, x13
c.lui x19, 0x17
remuw x13, x19, x18
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x16, x19
fsgnjn.s f15, f16, f17
csrrs x17, fflags, x0
fence.i
fmaxm.s f16, f13, f20
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3260205482 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2099865457 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f16, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
fclass.s x18, f20
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x19, x16, x15
slliw x17, x17, 27
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x20, x16
fcvt.l.s x16, f16, dyn
csrrs x19, fflags, x0
sub x13, x18, x17
c.xor x14, x14
fmax.s f16, f19, f15
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x14, x16
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x16, x19
fmadd.s f18, f20, f14, f15, rtz
csrrs x14, fflags, x0
mulhsu x15, x15, x15
fsgnjx.d f19, f20, f20
csrrs x17, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmaxm.s f15, f14, f18
csrrs x17, fflags, x0
fence irw, o
addiw x14, x13, -931
fltq.s x17, f16, f16
csrrs x18, fflags, x0
fence.i
fsgnjx.s f19, f18, f18
csrrs x14, fflags, x0
srai x16, x18, 34
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 13(x10)
fmv.w.x f17, x18
csrrs x16, fflags, x0
fmv.x.d x13, f15
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.and x15, x14
fence.i
fnmadd.d f13, f17, f15, f13, rne
csrrs x20, fflags, x0
fmax.d f18, f19, f14
csrrs x16, fflags, x0
fleq.d x20, f16, f19
csrrs x19, fflags, x0
c.li x17, 31
fence.i
flt.d x14, f16, f19
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 6972726167136150588 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3246423364560342414 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.d f14, f18, f13, dyn
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 8
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x14
srai x15, x13, 21
c.addw x13, x15
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x16, x17
fence.i
remuw x20, x20, x18
fence.i
fnmsub.d f16, f20, f17, f17, rdn
csrrs x19, fflags, x0
c.or x14, x14
fence.i
fmax.s f16, f17, f14
csrrs x17, fflags, x0
fence.i
li x2, 2415919037
c.lwsp x19, 16(sp)
li x19, -7840649533332310092
csrrw x15, time, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x18
csrrs x19, fflags, x0
li x17, -9223372036854775806
csrrw x17, mcause, x17
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x14, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 8(sp)
fence.i
fmsub.d f15, f19, f16, f16, rup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x17
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, 15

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