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
li x13, 0x8afee5a43fb09c49
li x14, 0xa095cc1e692fd85d
li x15, 0xdaa2cd2aa94a9f3e
li x16, 0x1dbe1683bfacbf8e
li x17, 0xf5d260c284687e34
li x18, 0xe16894abe4a99861
li x19, 0xb7c153bf70837a3d
li x20, 0xc7fd1376e21e74d7
li x8, 0xa8b9b5dac9ac7722
fmv.d.x f13, x8
li x8, 0x3701785b3e127045
fmv.d.x f14, x8
li x8, 0x53df79558d2e100
fmv.d.x f15, x8
li x8, 0xd213e41651df779f
fmv.d.x f16, x8
li x8, 0x3c0db3b7c8a8595a
fmv.d.x f17, x8
li x8, 0x3271255fa11ae270
fmv.d.x f18, x8
li x8, 0xc3f6ba3503bcf43d
fmv.d.x f19, x8
li x8, 0x3de5e2057e55507
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc29d90bfe043b8d6
sd x10, 0(x9)
li x10, 0xc1c1a204f365630f
sd x10, 8(x9)
li x10, 0xf64da80ad15f4fd4
sd x10, 16(x9)
li x10, 0xcbe3ca32c5c1e5b7
sd x10, 24(x9)
li x10, 0x5d87b2eb448d8998
sd x10, 32(x9)
li x10, 0xf948eb20e24b26b7
sd x10, 40(x9)
li x10, 0x5b0b144ac624fae8
sd x10, 48(x9)
li x10, 0xd2b587be10721d71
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
fcvt.s.lu f18, x13, dyn
csrrs x15, fflags, x0
fltq.d x16, f18, f20
csrrs x19, fflags, x0
fmin.s f15, f16, f16
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
and x18, x17, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x14, 142
csrrc x15, fcsr, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
remu x15, x13, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fence.i
fmsub.s f13, f17, f17, f16, dyn
csrrs x19, fflags, x0
fence.i
li x8, 2415919053
ld x20, 4(x8)
fmaxm.d f14, f20, f14
csrrs x18, fflags, x0
fsgnjx.s f19, f13, f19
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.d x15, f14, rup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x17, x16, 1328
fnmadd.s f18, f13, f19, f14, rdn
csrrs x18, fflags, x0
fence.i
fcvt.w.d x16, f16, rdn
csrrs x15, fflags, x0
li x11, 2415919071
c.sw x14, 16(x11)
andi x18, x13, -382
li x18, 1107896092
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x20, dcsr, x18
li x2, 2415919040
c.sdsp x18, 8(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x14
fence.i
li x18, 2
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrs x18, frm, x18
fcvt.d.wu f17, x13
csrrs x17, fflags, x0
c.subw x13, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x14
remu x13, x20, x18
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x15, x15
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 4(x9)
slti x18, x14, 1080
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3717135276 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4218638510 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f19, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.d f13, f15, f14
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x19, x18
xori x16, x20, -921
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 10(x8)
fle.s x16, f20, f19
csrrs x17, fflags, x0
fli.d f19, 0x1.0p-7
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f13, f14, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x20, x16
addiw x16, x14, -2009
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.sub x13, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 7(x10)
csrrs x14, fflags, x0
fence.i
fcvt.wu.d x18, f13, rmm
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sllw x13, x17, x20
fadd.d f19, f15, f15, rtz
csrrs x18, fflags, x0
li x11, 2415919059
sb x19, 15(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
addi x13, x15, -550
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addiw x16, -31
lui x16, 290816
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f19, f15, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.andi x14, -29
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
divw x13, x20, x15
feq.d x18, f15, f13
csrrs x15, fflags, x0
li x11, 2415919055
lwu x20, 8(x11)
fltq.s x14, f19, f17
csrrs x18, fflags, x0
fnmadd.d f13, f15, f16, f14, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x19, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x16, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919035
lbu x17, 2(x10)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.xor x14, x15
fli.d f17, 2.0
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x20, x16, -1931
c.li x13, 9
fcvt.d.wu f20, x19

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