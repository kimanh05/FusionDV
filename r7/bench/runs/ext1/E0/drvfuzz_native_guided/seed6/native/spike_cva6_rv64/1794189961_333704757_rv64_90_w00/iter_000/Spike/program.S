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
li x13, 0x7e725da5b079af93
li x14, 0x7369c2bceee1bad5
li x15, 0xfc86aa3b6c54829c
li x16, 0x9d950cc3a7a9df13
li x17, 0xe44aa80cf4d36da4
li x18, 0xffb42abcaabc2e02
li x19, 0x47d84581f578ebf
li x20, 0x4418af62ab7f519d
li x8, 0xd05dea1c4fa0d5dc
fmv.d.x f13, x8
li x8, 0xc5f69185a4773d50
fmv.d.x f14, x8
li x8, 0xb3f59fb56cb471b
fmv.d.x f15, x8
li x8, 0xeac6cfbaad67880c
fmv.d.x f16, x8
li x8, 0x6bc9e72a7ce2d61f
fmv.d.x f17, x8
li x8, 0xa109a0db66b50de4
fmv.d.x f18, x8
li x8, 0x1d997dc662a63131
fmv.d.x f19, x8
li x8, 0x3b163230b682e6c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x321d0bc2e9a236aa
sd x10, 0(x9)
li x10, 0xac811c077e094ca7
sd x10, 8(x9)
li x10, 0xf3ef5fe2bb6c5b9b
sd x10, 16(x9)
li x10, 0x2c14a8cf8fc45f98
sd x10, 24(x9)
li x10, 0x1510b026b326fc3
sd x10, 32(x9)
li x10, 0xc28625da56a351b4
sd x10, 40(x9)
li x10, 0x3398a1ad1399f47f
sd x10, 48(x9)
li x10, 0xd1c9a286fede60e1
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
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x17, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sll x16, x14, x14
csrrwi x19, instret, 24
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x20, 54
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, -11
fence.i
divw x18, x17, x19
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 4(x9)
mulhu x17, x14, x16
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x20, x17
c.or x14, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.d x16, f16, f14
csrrs x17, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x12)
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x12)
xor x13, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulw x19, x15, x17
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 16(x11)
add x17, x20, x20
fmadd.d f20, f17, f19, f17, rne
csrrs x18, fflags, x0
fence.i
feq.s x15, f15, f19
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, -26
fsqrt.d f20, f16, rtz
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
c.add x18, x16
fmin.s f15, f16, f20
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xori x14, x16, 1748
fence.i
fsub.d f20, f20, f16, rne
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f19, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x16
sra x19, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.add x13, x19
fcvt.d.lu f13, x20, rne
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f14, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
lui x17, 987136
divuw x14, x20, x13
csrrsi x16, time, 2
fence.i
li x18, 23
csrrc x17, fcsr, x18
c.srli x13, 57
li x16, -1 # SDModel boundary_value: integer boundary operand
or x19, x16, x16
li x11, 2415919068
sd x18, 13(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x14, x19, x18
fmax.d f19, f14, f18
csrrs x14, fflags, x0
fsgnjn.s f13, f13, f14
csrrs x18, fflags, x0
fmadd.s f15, f15, f13, f13, rtz
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919056
c.sw x13, 0(x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x19, x18
sub x17, x14, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3755157725 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 294874523 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 14(x8)
csrrs x16, fflags, x0
c.addi x14, -25
li x11, 2415919045
lh x19, 13(x11)
fminm.s f18, f16, f18
csrrs x17, fflags, x0
fence.i
li x12, 2415919052
c.lw x15, 16(x12)
fround.s f19, f18, rmm
csrrs x13, fflags, x0
li x20, 0
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrw x13, frm, x20
fence.i
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x15, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f13, f16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f18, f15, f13
csrrs x19, fflags, x0
c.ebreak
c.lui x16, 0x1
fence.i
mulhu x16, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x15, -7
fmaxm.s f14, f18, f20
csrrs x17, fflags, x0
fltq.s x20, f13, f20
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919067
fsd f17, 9(x10)
csrrs x18, fflags, x0
li x19, -7925654364579772905
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x19, dscratch1, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sll x18, x18, x15
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 13(x10)
fcvt.l.s x18, f14, rup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f13 # Post data-sensitive cleanup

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