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
li x13, 0x2ca90ae99a40a09f
li x14, 0x229509d9f9974513
li x15, 0x4afcdcfc2c235b08
li x16, 0xda6490dc60ecc639
li x17, 0x74c16c4bb4a35382
li x18, 0xce685d05519a800b
li x19, 0xf1ddd3cd7903f046
li x20, 0x8e1a68e17a408740
li x8, 0x3576da0d22196d32
fmv.d.x f13, x8
li x8, 0xa7f2f6534279c9
fmv.d.x f14, x8
li x8, 0x752fa03abda9e574
fmv.d.x f15, x8
li x8, 0x5981953d8d1608b6
fmv.d.x f16, x8
li x8, 0x21642c76aa3e047b
fmv.d.x f17, x8
li x8, 0x95e70830ee89b54c
fmv.d.x f18, x8
li x8, 0x6866131537e7dc15
fmv.d.x f19, x8
li x8, 0x4edfa9856b284563
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x80a3d04af1cb714
sd x10, 0(x9)
li x10, 0xb879717802a15367
sd x10, 8(x9)
li x10, 0x9354f5935dc41963
sd x10, 16(x9)
li x10, 0x914ecfb52d6d401a
sd x10, 24(x9)
li x10, 0x555d49210783937a
sd x10, 32(x9)
li x10, 0x6bd8d1cab8ce240a
sd x10, 40(x9)
li x10, 0x8fccf96e0f3ebee2
sd x10, 48(x9)
li x10, 0x3a017abb42173173
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsqrt.s f13, f14, rmm
csrrs x15, fflags, x0
li x12, 2415919043
c.lw x15, 4(x12)
ori x19, x18, -1108
fmsub.d f20, f16, f19, f14, rmm
csrrs x14, fflags, x0
addiw x15, x14, 470
csrrwi x16, mtval, 16
c.add x14, x13
c.ebreak
mulh x20, x18, x13
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 5(x12)
fsub.s f20, f19, f16, dyn
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x19, rup
csrrs x13, fflags, x0
fmv.x.w x14, f13
csrrs x15, fflags, x0
li x10, 2415919055
fld f18, 11(x10)
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
c.xor x13, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x13, x17, x14
fsqrt.d f16, f15, rup
csrrs x13, fflags, x0
froundnx.d f19, f18, dyn
csrrs x20, fflags, x0
c.ebreak
c.sub x15, x13
slti x18, x19, -283
fcvt.w.s x15, f19, rtz
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x13, x14, x19
c.xor x13, x13
slli x13, x14, 52
fltq.s x18, f16, f14
csrrs x17, fflags, x0
remu x18, x16, x19
fcvt.s.lu f18, x14, rne
csrrs x20, fflags, x0
li x9, 2415919033
sw x19, 16(x9)
addiw x20, x20, -1877
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 1
fcvt.lu.d x17, f20, rmm
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x16, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.d f14, f19, f19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 13(x8)
fmv.w.x f14, x19
csrrs x18, fflags, x0
fmax.d f18, f13, f15
csrrs x20, fflags, x0
froundnx.s f19, f20, dyn
csrrs x18, fflags, x0
mulh x18, x15, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x17, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x20, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x13, x19, x17
fminm.s f18, f13, f14
csrrs x16, fflags, x0
fence.i
fcvt.s.d f17, f15, dyn
csrrs x20, fflags, x0
li x2, 2415919056
c.swsp x15, 8(sp)
li x20, -329139179103641043
csrrc x19, cycle, x20
fence.i
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x17, fflags, x0
li x2, 2415919058
c.swsp x20, 8(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x14
fence.i
fdiv.d f18, f17, f14, dyn
csrrs x17, fflags, x0
srliw x17, x15, 13
andi x19, x20, -481
mulhsu x15, x16, x19
li x20, 2076830761487873263
csrrs x17, cycle, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fence.i
fence.i
fence.i
ori x17, x18, -238
froundnx.s f16, f15, rup
csrrs x19, fflags, x0
fleq.d x13, f15, f13
csrrs x20, fflags, x0
fmv.x.w x19, f19
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x15, dyn
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 52
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f16, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f17, f13, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x20, 31
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x8)
sra x14, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x18, fflags, 14
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x15, x19
divu x15, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.d x19, f14, f15
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x17, 0xb
fsqrt.d f20, f17, rtz
csrrs x13, fflags, x0
fence.i
slliw x17, x16, 24
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1135987606 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1658278867 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.s x17, f16, rne
csrrs x17, fflags, x0
fsub.d f13, f19, f19, rmm
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x16, x15, x19
div x18, x17, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x20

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