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
li x13, 0x64c3e9562ae78181
li x14, 0xa0817a0f6c9db6fd
li x15, 0x95ae8989856ef5f6
li x16, 0xa34d4459f1edb65b
li x17, 0x1e3493a2119c4bf7
li x18, 0x976af03116cfa525
li x19, 0xe58843c333cd77e4
li x20, 0x26faf90f8e9dca33
li x8, 0x8f8046a943d95f0d
fmv.d.x f13, x8
li x8, 0xc9542c29d8981d15
fmv.d.x f14, x8
li x8, 0x4b508ebda69cdc7
fmv.d.x f15, x8
li x8, 0x92c89ce39f99583f
fmv.d.x f16, x8
li x8, 0xa20183b1471ffcee
fmv.d.x f17, x8
li x8, 0xb9606262408bbe76
fmv.d.x f18, x8
li x8, 0xe169d5ae5a4ac774
fmv.d.x f19, x8
li x8, 0xf1e358ae9f9ca399
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8cfc7c0674998b76
sd x10, 0(x9)
li x10, 0x5d5a84c83c0e55f3
sd x10, 8(x9)
li x10, 0xfa7899af87b976bd
sd x10, 16(x9)
li x10, 0xb683d08b49ec34e2
sd x10, 24(x9)
li x10, 0xa9b96eaafe1e2c1
sd x10, 32(x9)
li x10, 0xbad9bd772b806b33
sd x10, 40(x9)
li x10, 0x27f3442704c4036e
sd x10, 48(x9)
li x10, 0x6f4bc5a0008077cc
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
fcvt.s.lu f16, x18, rdn
csrrs x18, fflags, x0
fence.i
li x2, 2415919071
c.sdsp x19, 16(sp)
mulhu x19, x13, x19
fmaxm.d f16, f13, f18
csrrs x13, fflags, x0
div x17, x14, x18
remw x13, x16, x19
c.subw x13, x14
fminm.d f16, f14, f13
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x14
csrrs x20, fflags, x0
sll x17, x17, x20
fence.i
li x8, 2415919072
c.sw x15, 8(x8)
c.addi x19, 22
fence.i
c.andi x13, -29
fcvt.s.wu f15, x14, rtz
csrrs x18, fflags, x0
fli.d f19, 1.75
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x14, x13
li x12, 2415919047
sb x14, 13(x12)
fence.i
divw x16, x14, x16
li x16, 1107534084
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x20, dcsr, x16
c.addi16sp sp, 16
mul x19, x17, x13
fcvt.d.w f13, x15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
mul x17, x20, x18
fmadd.d f15, f19, f18, f20, rne
csrrs x15, fflags, x0
fence.i
fleq.s x20, f19, f19
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x13, x20
fence.i
mulw x13, x13, x17
fmul.s f19, f17, f17, rtz
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x15, x19
c.addw x15, x13
li x9, 2415919065
fsw f15, 11(x9)
csrrs x17, fflags, x0
li x12, 2415919038
c.ld x13, 8(x12)
li x8, 2415919052
lbu x20, 4(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919071
c.sd x14, 0(x9)
fsqrt.s f13, f13, rmm
csrrs x15, fflags, x0
fcvt.s.l f13, x20, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fence.i
fsgnjx.s f14, f20, f18
csrrs x14, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x16, x16
fminm.s f19, f13, f14
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 0(x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x10)
fcvt.s.l f18, x17, rmm
csrrs x16, fflags, x0
sraw x13, x19, x13
fnmsub.d f20, f15, f19, f16, rmm
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, rne
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srliw x18, x18, 6
sltu x15, x18, x16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x20, x17
remw x13, x18, x16
fmin.s f18, f16, f13
csrrs x19, fflags, x0
c.addiw x18, 2
fcvtmod.w.d x19, f17, rtz
csrrs x18, fflags, x0
fminm.s f19, f15, f13
csrrs x19, fflags, x0
li x2, 2415919047
c.ldsp x19, 8(sp)
fclass.s x16, f19
csrrs x13, fflags, x0
fence.i
fcvt.l.d x15, f15, rmm
csrrs x14, fflags, x0
fmin.s f18, f19, f18
csrrs x17, fflags, x0
li x17, -5194925986885544032
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x14, instret, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x19, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f13, f18, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.d f14, f15, f19, f13, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 440732807 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 256533910 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.s f17, f19, f19
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x19
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 7(x8)
csrrs x18, fflags, x0
fcvt.s.lu f19, x14, rmm
csrrs x20, fflags, x0
or x15, x13, x13
fcvt.l.d x14, f17, rne
csrrs x18, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 8(x9)
fcvt.s.lu f16, x15, rmm
csrrs x20, fflags, x0
sll x17, x18, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slt x17, x17, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 24
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access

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