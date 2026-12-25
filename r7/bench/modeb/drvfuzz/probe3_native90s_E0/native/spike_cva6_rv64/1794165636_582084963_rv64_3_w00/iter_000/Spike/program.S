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
li x13, 0x6220ca8f9464bd8f
li x14, 0x4e20666658d5d9d9
li x15, 0x49fd44e1370f1c01
li x16, 0x6cffc86236b36e5f
li x17, 0x2eb26e0bdf9cc824
li x18, 0x5025852f90d35c97
li x19, 0x60f991e38229bef1
li x20, 0xb3cb0cb5163d4e13
li x8, 0x6cb83b297ba04d96
fmv.d.x f13, x8
li x8, 0xfb033a42f705d6f5
fmv.d.x f14, x8
li x8, 0xa95dffd0bc54e2b4
fmv.d.x f15, x8
li x8, 0xcb5baf585b2efb24
fmv.d.x f16, x8
li x8, 0x936f54924af8af3c
fmv.d.x f17, x8
li x8, 0xfd078c19abcd6ee
fmv.d.x f18, x8
li x8, 0x2f2202430e6d1355
fmv.d.x f19, x8
li x8, 0x90eb64ba4221cb79
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb57e8120246de7be
sd x10, 0(x9)
li x10, 0x38e4b517b433212d
sd x10, 8(x9)
li x10, 0xacf612ac6ef550
sd x10, 16(x9)
li x10, 0x1f5dbc773b360546
sd x10, 24(x9)
li x10, 0x55479fdce24d4f39
sd x10, 32(x9)
li x10, 0xed96203cb2e17ca1
sd x10, 40(x9)
li x10, 0xe3278da49ee40e1b
sd x10, 48(x9)
li x10, 0x1f0afd09aa38d2b3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x15, x17
fsub.d f19, f15, f19, dyn
csrrs x19, fflags, x0
li x19, -434166840830448300
csrrw x19, dpc, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.d f18, f13, f13
csrrs x17, fflags, x0
fsqrt.s f20, f18, rtz
csrrs x20, fflags, x0
fminm.s f17, f14, f20
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x16
fcvt.l.d x15, f15, rdn
csrrs x18, fflags, x0
c.sub x15, x13
fsub.d f19, f20, f16, rmm
csrrs x18, fflags, x0
fence.i
li x2, 2415919049
c.sdsp x18, 8(sp)
c.li x20, 1
fsqrt.d f20, f20, dyn
csrrs x15, fflags, x0
feq.s x15, f15, f15
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 8(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x17
c.li x14, -25
andi x20, x15, -243
fsub.d f17, f16, f17, rmm
csrrs x17, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 7(x8)
fcvt.d.w f13, x15
csrrs x19, fflags, x0
fleq.s x14, f16, f19
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f16, f17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
addi x15, x19, -832
li x12, 2415919059
c.lw x14, 8(x12)
srli x16, x13, 37
remw x18, x13, x16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x19, x17
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x16, x14
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 11(x10)
fmax.s f17, f18, f16
csrrs x18, fflags, x0
remu x16, x15, x19
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 6(x12)
fli.d f15, 2.5
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, rdn
csrrs x14, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 9(x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sra x14, x15, x15
fence.i
srliw x19, x19, 29
c.addiw x15, 23
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, -14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slti x16, x16, -750
fence.i
fence.i
fcvt.d.wu f14, x20
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x19
li x2, 2415919041
c.swsp x17, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraiw x19, x13, 9
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, 1388
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
froundnx.s f15, f15, rdn
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
c.andi x14, 15
fadd.s f14, f14, f16, dyn
csrrs x20, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x19, x17, x14
divuw x16, x18, x14
fsgnjx.d f13, f13, f13
csrrs x19, fflags, x0
fence.i
c.andi x13, -23
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 16(x12)
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x16, x15
mul x13, x19, x19
fmadd.d f13, f15, f15, f16, dyn
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
and x13, x19, x16
fence.i
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x17
csrrs x17, fflags, x0
c.addiw x14, -2
fmin.d f20, f19, f14
csrrs x19, fflags, x0
fmsub.s f15, f20, f13, f18, rne
csrrs x13, fflags, x0
mulhu x14, x20, x15
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 4(x12)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f13, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x14
li x12, 2415919053
fld f16, 8(x12)
csrrs x15, fflags, x0
xor x13, x13, x19
li x17, -3660895068665731702
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x15, time, x17
li x2, 2415919060
c.ldsp x19, 8(sp)
fltq.s x14, f17, f14
csrrs x14, fflags, x0
c.li x15, 2
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x15, dyn
csrrs x13, fflags, x0
fmv.x.d x16, f19
csrrs x15, fflags, x0
fence.i
li x12, 2415919040
fsd f15, 5(x12)
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.add x17, x18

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