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
li x13, 0x5fa052326ae3be83
li x14, 0x339e05d4567ecb1e
li x15, 0xb8948d6120dc4ee9
li x16, 0xa37c2bce94bddb02
li x17, 0x7a0fff8e785f2bfd
li x18, 0xfd104d412274c520
li x19, 0x3735251775d5cf0c
li x20, 0x64d249556dec8c8d
li x8, 0xafadce1bcfe410c7
fmv.d.x f13, x8
li x8, 0x3fe03f0b88879fe6
fmv.d.x f14, x8
li x8, 0x8ba57579c9e6a58c
fmv.d.x f15, x8
li x8, 0x791317d4bb1ff5f4
fmv.d.x f16, x8
li x8, 0xad4f3d80f99af26b
fmv.d.x f17, x8
li x8, 0xece67bb12894ef9e
fmv.d.x f18, x8
li x8, 0x6d8abd05d2d5fefb
fmv.d.x f19, x8
li x8, 0x5af2637100f08f26
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x935900edc7ff128e
sd x10, 0(x9)
li x10, 0x7045759bac33c5f5
sd x10, 8(x9)
li x10, 0x28bd61e5a9b88e90
sd x10, 16(x9)
li x10, 0x6962926331ad9c27
sd x10, 24(x9)
li x10, 0x47a9fece6df63345
sd x10, 32(x9)
li x10, 0xb737d8334e108fa2
sd x10, 40(x9)
li x10, 0x15f06c75b9baf08d
sd x10, 48(x9)
li x10, 0xe5cd48de56a2e0bf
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
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, rtz
csrrs x16, fflags, x0
fence.i
fltq.d x17, f17, f18
csrrs x13, fflags, x0
fleq.s x19, f17, f14
csrrs x13, fflags, x0
li x10, 2415919048
lh x14, 9(x10)
li x11, 2415919044
lb x17, 2(x11)
fle.s x19, f19, f16
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x17, x15
li x11, 2415919033
c.sw x13, 8(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 27
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x18
fmaxm.s f20, f20, f17
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x14, x13
c.addiw x16, -12
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5923506275287482264 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2124982890133047773 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f18, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x15
csrrs x16, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 12(sp)
fence.i
lui x14, 1003520
c.ebreak
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addi x15, -8
fcvt.s.lu f19, x14, rtz
csrrs x19, fflags, x0
fcvt.s.d f16, f15, rtz
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f20, f19, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x13, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srl x17, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i
fmul.s f16, f16, f15, dyn
csrrs x18, fflags, x0
fmsub.d f13, f18, f19, f13, rdn
csrrs x18, fflags, x0
fsgnj.d f18, f18, f14
csrrs x15, fflags, x0
c.li x14, -11
fli.d f14, 16.0
csrrs x20, fflags, x0
li x9, 2415919053
sw x19, 4(x9)
li x10, 2415919056
flw f18, 14(x10)
csrrs x20, fflags, x0
li x8, 2415919065
lwu x15, 8(x8)
fltq.s x13, f13, f16
csrrs x20, fflags, x0
fcvt.l.d x13, f17, dyn
csrrs x13, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x13, rdn
csrrs x16, fflags, x0
c.addi16sp sp, 16
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x16, fflags, x0
fmul.d f20, f18, f16, rne
csrrs x13, fflags, x0
fence.i
fli.d f19, 0x1.0p-3
csrrs x18, fflags, x0
c.addw x13, x15
sllw x19, x14, x15
c.addw x14, x13
li x13, -2590020195338262451
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x14, instret, x13
fle.s x20, f16, f13
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x17, 262144
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
mulh x13, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x19, x18, x13
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f20, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919054
fsd f20, 1(x9)
csrrs x20, fflags, x0
mul x14, x18, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addiw x16, 15
fltq.s x19, f18, f14
csrrs x19, fflags, x0
addiw x17, x17, 2023
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.w f18, x18, rmm
csrrs x17, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 3(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f15, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srai x13, 6
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x15, -690
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 10(x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
c.lui x20, 0x10
fminm.d f20, f19, f14
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f15, f13, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x16, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
fence.i
sraw x17, x13, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x14, x19, x18
c.or x13, x14
remuw x18, x16, x15
fcvt.d.l f18, x16, dyn
csrrs x18, fflags, x0
fence.i
fcvt.s.w f20, x20, rne
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x19, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x13, x13
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup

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