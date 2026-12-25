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
li x13, 0x6f4e1cb83875a179
li x14, 0x326b8d08df1d0df8
li x15, 0x3f92378c1db2e31b
li x16, 0x20132a1770360f4e
li x17, 0x32a75f798570ad52
li x18, 0x5f31b6bd698f4f61
li x19, 0x647e949aebf79315
li x20, 0xed4165b791a24f92
li x8, 0xf8d4eafd0b4da51d
fmv.d.x f13, x8
li x8, 0xc485349aa85d263a
fmv.d.x f14, x8
li x8, 0xe79d333a3b57b9ac
fmv.d.x f15, x8
li x8, 0xb095de741df08a9a
fmv.d.x f16, x8
li x8, 0xc5d611df70003eb6
fmv.d.x f17, x8
li x8, 0xda7e37cc34bb37df
fmv.d.x f18, x8
li x8, 0xa05a4abf9058a73b
fmv.d.x f19, x8
li x8, 0x54ed1eb2492f23d3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd68a34bae7d5c427
sd x10, 0(x9)
li x10, 0x37ebef0975b756c8
sd x10, 8(x9)
li x10, 0xc0a4b337b8a8862a
sd x10, 16(x9)
li x10, 0xb043f1f0594a2a54
sd x10, 24(x9)
li x10, 0xff5ceda4ac223100
sd x10, 32(x9)
li x10, 0x5abe395f1a5cc147
sd x10, 40(x9)
li x10, 0x23e1c5e169cc3254
sd x10, 48(x9)
li x10, 0x3a3fca5cb75198b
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
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x15, x19, 44
mulh x14, x19, x20
fsub.d f14, f13, f15, dyn
csrrs x18, fflags, x0
c.nop
fence.i
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x14
fence iw, rw
fcvt.d.lu f13, x13, rmm
csrrs x20, fflags, x0
fmadd.s f15, f14, f19, f20, rtz
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.sub x14, x14
fsgnjx.s f16, f13, f15
csrrs x20, fflags, x0
srai x14, x17, 49
fence.i
slliw x15, x14, 27
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ori x20, x18, -137
fence.i
li x12, 2415919050
c.sd x14, 8(x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
mulhsu x16, x15, x16
slli x19, x14, 19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x19, 23
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x20, x19, -881
c.xor x15, x14
divu x13, x19, x15
fminm.s f15, f19, f17
csrrs x20, fflags, x0
fsgnjx.d f18, f13, f14
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mul x14, x17, x17
fcvt.l.s x20, f16, dyn
csrrs x14, fflags, x0
fence.i
fleq.s x18, f18, f18
csrrs x13, fflags, x0
fsgnjn.s f14, f20, f16
csrrs x16, fflags, x0
divw x20, x17, x16
slliw x19, x17, 1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x18, 749568
fmadd.d f16, f18, f18, f19, rne
csrrs x13, fflags, x0
fmaxm.d f16, f15, f13
csrrs x14, fflags, x0
fminm.s f17, f19, f16
csrrs x18, fflags, x0
fmin.s f14, f15, f14
csrrs x19, fflags, x0
fcvt.s.l f13, x14, dyn
csrrs x20, fflags, x0
divuw x18, x18, x19
fmaxm.d f15, f14, f16
csrrs x13, fflags, x0
fsgnj.s f14, f18, f19
csrrs x17, fflags, x0
fcvt.s.d f17, f17, dyn
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 61
froundnx.s f15, f18, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.d x16, f20, dyn
csrrs x14, fflags, x0
fmv.x.d x13, f16
csrrs x13, fflags, x0
fltq.s x16, f16, f13
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x20, x16
fmv.x.d x15, f18
csrrs x16, fflags, x0
froundnx.d f17, f20, rdn
csrrs x15, fflags, x0
fence.tso
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.s.wu f17, x16, rne
csrrs x13, fflags, x0
fminm.s f20, f20, f18
csrrs x17, fflags, x0
fcvt.s.lu f20, x15, rdn
csrrs x19, fflags, x0
fclass.s x13, f18
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x13, x19
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919052
c.lw x15, 0(x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x20, x17, 60
fence.i
froundnx.d f18, f18, rdn
csrrs x20, fflags, x0
sraiw x14, x16, 13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 59
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 7(x10)
fence.i
li x9, 2415919042
flw f17, 10(x9)
csrrs x15, fflags, x0
csrrsi x15, time, 5
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x19, x14
fence.i
flt.d x19, f15, f19
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x18, x15
fleq.d x15, f14, f14
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x16, x19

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