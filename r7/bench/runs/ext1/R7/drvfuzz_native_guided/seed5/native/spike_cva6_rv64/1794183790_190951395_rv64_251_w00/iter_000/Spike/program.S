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
li x13, 0x94749c6431e0e89c
li x14, 0x8eeafbd61fe35ded
li x15, 0x1d67447b5f9700db
li x16, 0x545cd458852388a3
li x17, 0x95246139960baa70
li x18, 0xd5c1c7f5258f0c9f
li x19, 0x8db58e31dcb3a427
li x20, 0x4bb3f4acbfd36a28
li x8, 0x60047a42ca5dfc02
fmv.d.x f13, x8
li x8, 0x53ec12661520101f
fmv.d.x f14, x8
li x8, 0x82cf607239b219cd
fmv.d.x f15, x8
li x8, 0xc2d90f0bac5b459e
fmv.d.x f16, x8
li x8, 0x171e6891f668f35e
fmv.d.x f17, x8
li x8, 0x295be1ff92e4f31e
fmv.d.x f18, x8
li x8, 0xb35885b90ae5ff1d
fmv.d.x f19, x8
li x8, 0xf72c29d06ea22974
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x23adc25c2da80289
sd x10, 0(x9)
li x10, 0x7e30ea3ecca71943
sd x10, 8(x9)
li x10, 0x55182fc41f3ec259
sd x10, 16(x9)
li x10, 0x66494e4da46a999f
sd x10, 24(x9)
li x10, 0xef90f142dac01fe3
sd x10, 32(x9)
li x10, 0xe638f72f190ec191
sd x10, 40(x9)
li x10, 0x82f9ee9fd9b58c07
sd x10, 48(x9)
li x10, 0xa23e616bfee88b19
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
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x13
c.or x14, x13
li x17, -1950594009166457635
csrrs x20, mtval, x17
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x17, x20
fmaxm.s f19, f13, f17
csrrs x20, fflags, x0
li x10, 2415919048
lh x16, 5(x10)
li x10, 2415919052
c.sw x13, 4(x10)
fltq.s x17, f17, f18
csrrs x14, fflags, x0
fli.d f20, 128.0
csrrs x13, fflags, x0
remuw x20, x19, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 10
fmaxm.s f15, f14, f13
csrrs x20, fflags, x0
c.ebreak
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
csrrsi x16, mcause, 6
li x17, 0 # SDModel boundary_value: integer boundary operand
xori x17, x17, 810
fcvt.wu.s x16, f15, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fdiv.s f16, f18, f17, rup
csrrs x15, fflags, x0
fence.i
fence.tso
fmv.x.w x14, f18
csrrs x19, fflags, x0
fence.i
li x11, 2415919072
flw f14, 5(x11)
csrrs x16, fflags, x0
fltq.s x13, f19, f14
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x15, x16
divu x16, x16, x14
fsub.s f15, f15, f17, rne
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srliw x13, x16, 26
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, dyn
csrrs x18, fflags, x0
li x9, 2415919058
sd x14, 7(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
c.addiw x19, 27
mulh x20, x20, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x18
fle.d x17, f20, f20
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x20, x17
c.addi x17, 10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x14, x14
ori x13, x15, -1829
csrrsi x16, dscratch1, 24
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x14, x18
fence.i
fcvt.s.l f14, x14, dyn
csrrs x16, fflags, x0
fltq.s x17, f19, f14
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919039
c.sd x13, 8(x10)
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sraiw x17, x15, 13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
c.xor x14, x13
fli.s f20, 1.25
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f19, f13, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.s f14, f20, rdn
csrrs x16, fflags, x0
fmadd.d f13, f19, f17, f15, dyn
csrrs x18, fflags, x0
li x10, 2415919040
c.lw x14, 16(x10)
fmsub.d f14, f13, f13, f19, dyn
csrrs x16, fflags, x0
li x15, 7235795582233463160
csrrw x15, dpc, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x19, x13, 680
fnmsub.d f13, f19, f16, f17, rdn
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f13, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsqrt.d f15, f13, dyn
csrrs x19, fflags, x0
fsub.d f18, f17, f18, rup
csrrs x13, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
slli x16, x18, 46
rem x18, x19, x20
mulh x19, x15, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x10)
fli.d f15, 0.375
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
or x19, x18, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
xor x18, x18, x19
li x12, 2415919057
lhu x20, 1(x12)
fnmadd.s f20, f15, f19, f20, rmm
csrrs x18, fflags, x0
fence.i
fli.s f20, 1.75
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, rup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand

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