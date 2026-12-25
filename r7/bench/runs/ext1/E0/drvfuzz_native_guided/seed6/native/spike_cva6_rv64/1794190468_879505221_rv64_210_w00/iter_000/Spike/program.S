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
li x13, 0x2e875e1ea2fb3e80
li x14, 0x261adc83bf5ec3fd
li x15, 0x23d8a58a5690a55
li x16, 0xe9d351635c7ce6f3
li x17, 0x2d24185da6e96896
li x18, 0x3b92d991a6057316
li x19, 0x8b75dc51ed8938c3
li x20, 0xfde2f52f19b542b7
li x8, 0xdfb4a65a40a19516
fmv.d.x f13, x8
li x8, 0x83279bc2d0d58649
fmv.d.x f14, x8
li x8, 0x62d8666b122e8d95
fmv.d.x f15, x8
li x8, 0x251e431c71cd5588
fmv.d.x f16, x8
li x8, 0x7a5b80358adf5093
fmv.d.x f17, x8
li x8, 0x490307322ba3c3e4
fmv.d.x f18, x8
li x8, 0xf5353410797cc751
fmv.d.x f19, x8
li x8, 0x5e65b463df2f0b24
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x716bdcecafe9018a
sd x10, 0(x9)
li x10, 0xbe5e903c9088c4c1
sd x10, 8(x9)
li x10, 0xc98513f4e2cb8480
sd x10, 16(x9)
li x10, 0xb62689a2b91d405e
sd x10, 24(x9)
li x10, 0x534c1dd022ffbda2
sd x10, 32(x9)
li x10, 0xf2cc556bda0a9e2e
sd x10, 40(x9)
li x10, 0x33f11a3ca0ea23ad
sd x10, 48(x9)
li x10, 0xb1d9f6d471899d9d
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
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, rmm
csrrs x17, fflags, x0
fnmsub.d f15, f13, f17, f17, rmm
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sra x16, x15, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x13, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f16, f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x20, 29
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x15, x16, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
fcvt.s.w f13, x17, dyn
csrrs x17, fflags, x0
csrrsi x16, instret, 3
li x18, 0 # SDModel boundary_value: integer boundary operand
srlw x16, x18, x18
fence.i
c.nop
fleq.d x14, f18, f18
csrrs x19, fflags, x0
fence.i
fltq.d x15, f17, f15
csrrs x16, fflags, x0
fltq.d x20, f13, f13
csrrs x18, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 7(x11)
csrrs x18, fflags, x0
li x9, 2415919032
ld x17, 5(x9)
fle.d x16, f19, f19
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8118701406349015211 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4118228868351282683 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f18, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x13, f20, f16
csrrs x19, fflags, x0
fltq.d x15, f19, f16
csrrs x20, fflags, x0
div x19, x19, x19
fence.i
fcvt.l.d x14, f14, dyn
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x14, rup
csrrs x17, fflags, x0
c.andi x13, 31
fence.i
froundnx.d f15, f17, rup
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
li x20, -1 # SDModel boundary_value: integer boundary operand
srliw x14, x20, 28
sub x15, x15, x15
c.mv x13, x15
c.subw x13, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
c.addi x20, 29
li x19, 5546793473885332941
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x19, mtval2, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x16, x20
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 1(x12)
c.addi x19, 18
csrrwi x18, dscratch0, 15
divuw x14, x14, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 16(sp)
mulhsu x20, x13, x17
addiw x16, x13, -1130
mul x14, x14, x16
c.slli x17, 35
fmaxm.s f17, f15, f17
csrrs x20, fflags, x0
xor x14, x17, x16
fmaxm.s f18, f19, f18
csrrs x17, fflags, x0
fcvt.d.lu f16, x14, dyn
csrrs x14, fflags, x0
div x17, x18, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f20, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.s x19, f18, f17
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x17, x17, -1457
fminm.s f19, f20, f17
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slti x16, x20, 1454
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x18, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x15, x13, 1869
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x19, 991232
fence.i
li x20, 30
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrc x15, mcause, x20
flt.s x15, f16, f20
csrrs x20, fflags, x0
fcvt.wu.d x19, f14, rup
csrrs x15, fflags, x0
li x2, 2415919044
c.ldsp x15, 0(sp)
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f20, f14, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
addiw x13, x16, -964
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x17, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x17, 2
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x15, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, rmm
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x17
li x11, 2415919062
lhu x19, 7(x11)
fence.i
li x20, 2287597580570668150
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrw x14, mtval, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x15, 61
fminm.d f17, f20, f16
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f16, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fcvt.lu.d x15, f14, rup
csrrs x18, fflags, x0
c.nop
fmv.x.w x13, f17
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 7767462403857857042 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 6780806316292607356 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f20, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x15, f13, f20
csrrs x20, fflags, x0
fli.s f15, 0.75
csrrs x19, fflags, x0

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