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
li x13, 0xa13967cce903d01a
li x14, 0xfbbd77e9f53ac102
li x15, 0xaf5b6e45dd68c082
li x16, 0x5cc834e3fd2cdaab
li x17, 0xbeaa31ae7542bc2c
li x18, 0xe4336f7364b307b
li x19, 0xef3014bfc567135e
li x20, 0xe0702ce24eb8b34
li x8, 0x2622cbe189145f6b
fmv.d.x f13, x8
li x8, 0x93874fc67c06250d
fmv.d.x f14, x8
li x8, 0xea027d9b70afc148
fmv.d.x f15, x8
li x8, 0xb1912450c7d0672
fmv.d.x f16, x8
li x8, 0x512bc2e355844b51
fmv.d.x f17, x8
li x8, 0xa0c72ec033d212be
fmv.d.x f18, x8
li x8, 0x8d4528e7fd9c40a5
fmv.d.x f19, x8
li x8, 0xe78115e8542112ed
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9d814c56e92a432b
sd x10, 0(x9)
li x10, 0x5fc659a9cae48e57
sd x10, 8(x9)
li x10, 0xfdb4f2bb79b2d5a8
sd x10, 16(x9)
li x10, 0xa431fa43613363fe
sd x10, 24(x9)
li x10, 0xc32ec435c2ccaae6
sd x10, 32(x9)
li x10, 0xfe602e3c56167bbb
sd x10, 40(x9)
li x10, 0x478c7f4efe9508b
sd x10, 48(x9)
li x10, 0x76507072f8be561f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x16, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, -7
fnmsub.d f16, f17, f13, f18, rmm
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f20, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x19, x15
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addi x18, -12
sll x15, x15, x17
li x2, 2415919054
c.lwsp x19, 12(sp)
fcvt.s.lu f19, x15, rne
csrrs x16, fflags, x0
li x8, 2415919070
c.lw x13, 12(x8)
c.addi16sp sp, 16
fsgnjx.s f14, f16, f15
csrrs x13, fflags, x0
li x17, 8196635875910321507
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrw x19, mtval2, x17
fmv.x.w x18, f14
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x16, x17, x20
fdiv.d f14, f18, f19, rup
csrrs x17, fflags, x0
fmv.x.d x14, f16
csrrs x19, fflags, x0
fadd.s f14, f14, f16, rup
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x19, x14
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x10)
c.mv x15, x19
fence.i
fsgnjx.s f13, f15, f13
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x13
csrrs x15, fflags, x0
c.and x14, x13
fsgnj.s f13, f20, f14
csrrs x18, fflags, x0
fli.d f13, 0.625
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x13, x13, x13
fmul.d f15, f19, f17, dyn
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x15, x15
fence.i
li x20, -3447604838736879032
csrrw x13, dpc, x20
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 1(x12)
sraw x19, x18, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 7239529600497697758 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3093132700047078329 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f15, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrci x19, dscratch0, 21
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 10(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 52
fmadd.s f14, f14, f16, f17, rmm
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
c.nop
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 0(sp)
fence.i
fence.i
mul x20, x20, x14
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 14(x10)
fminm.d f13, f15, f17
csrrs x13, fflags, x0
fdiv.s f16, f17, f16, dyn
csrrs x19, fflags, x0
fence.i
fminm.s f14, f16, f19
csrrs x14, fflags, x0
li x10, 2415919043
sd x18, 6(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x15, x14, 31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fcvt.s.d f14, f19, rdn
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ori x15, x17, 1455
fltq.s x20, f15, f20
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2415098469 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
ori x19, x17, 447
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919057
c.ldsp x17, 0(sp)
flt.d x15, f15, f20
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f18, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.d f14, f18, f20
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x17, x15
li x2, 2415919051
c.ldsp x20, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x20, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x15
fmv.x.w x18, f16
csrrs x13, fflags, x0
fcvt.s.w f15, x20, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1452568464 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3731880515 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f18, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
fli.s f19, 16.0
csrrs x15, fflags, x0
xor x19, x13, x16
c.li x14, 12
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x17, x19, x16
sltiu x13, x16, -1747
fnmsub.s f13, f15, f14, f19, rne
csrrs x19, fflags, x0
lui x15, 610304
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f18, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f15, f17, f19
csrrs x14, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 14(x11)
fence.i
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x16, x20
fence.i
fcvt.lu.d x20, f18, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f20, dyn # Post data-sensitive cleanup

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