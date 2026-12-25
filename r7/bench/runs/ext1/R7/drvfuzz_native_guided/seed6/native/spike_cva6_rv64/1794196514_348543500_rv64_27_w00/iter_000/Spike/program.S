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
li x13, 0xbf157ea0c22d0ac9
li x14, 0x36602cf1fec030f4
li x15, 0x5bd3eb74b14c719c
li x16, 0xec6f94c222674147
li x17, 0x9ef7ede05136ffd4
li x18, 0xca4e4ad2a4c6c258
li x19, 0x7c73bc2fec301d03
li x20, 0x94424005426fffc2
li x8, 0x1107f27966da8c36
fmv.d.x f13, x8
li x8, 0x232cb39312a7d032
fmv.d.x f14, x8
li x8, 0xc76070840907ad4b
fmv.d.x f15, x8
li x8, 0x653e2c327703af6c
fmv.d.x f16, x8
li x8, 0x613147b1a945c36d
fmv.d.x f17, x8
li x8, 0x725535063a9bf32a
fmv.d.x f18, x8
li x8, 0xd227a5a445c18681
fmv.d.x f19, x8
li x8, 0xc53d6db168ae6dcd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x44aeac07f5721416
sd x10, 0(x9)
li x10, 0x14a62fc5012269c2
sd x10, 8(x9)
li x10, 0x4e93c4fe2c24b0e0
sd x10, 16(x9)
li x10, 0x9db1a041f7aa7414
sd x10, 24(x9)
li x10, 0xdb87a3759eb9324c
sd x10, 32(x9)
li x10, 0xad3f29a02d6c049
sd x10, 40(x9)
li x10, 0xdf85a62558488822
sd x10, 48(x9)
li x10, 0x2965e9125a00f9cd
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
fence.i
fround.s f15, f14, rup
csrrs x15, fflags, x0
fmin.d f14, f19, f14
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f17, 0.5
csrrs x19, fflags, x0
fmsub.s f20, f14, f20, f13, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.d f19, f15, f20, f18, rup
csrrs x18, fflags, x0
addi x15, x14, 1265
li x19, 1 # SDModel boundary_value: integer boundary operand
sub x15, x19, x13
fminm.s f13, f17, f16
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x13, x16, x19
fence.i
fleq.d x16, f19, f16
csrrs x19, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 1(x9)
fence.i
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 11(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x17, x16, 525
fence.i
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x15, x17, x20
c.addi16sp sp, 16
fence.i
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fli.d f13, 0.375
csrrs x17, fflags, x0
c.lui x13, 0xfffe2
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x19
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x17, x17
rem x19, x15, x15
fence.i
fence.i
csrrwi x16, frm, 22
fcvt.w.s x15, f20, rup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x18, x20, x16
fmv.d.x f18, x16
csrrs x15, fflags, x0
fsgnjn.s f14, f17, f17
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
andi x15, x17, -1221
c.mv x20, x14
fcvt.s.wu f20, x13, dyn
csrrs x18, fflags, x0
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.s f17, f20, f18, f18, dyn
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 0(x9)
csrrs x15, fflags, x0
slli x16, x20, 52
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
rem x16, x15, x13
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x19, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulh x20, x17, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x14, x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f14, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.s f19, f14, f18
csrrs x20, fflags, x0
c.addi x18, 23
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2240843175 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 177993473 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 5(x8)
fclass.d x20, f17
csrrs x18, fflags, x0
li x8, 2415919036
c.sw x14, 8(x8)
li x2, 2415919061
c.swsp x14, 4(sp)
fsgnjn.s f16, f19, f19
csrrs x19, fflags, x0
li x15, 11
csrrs x19, mcause, x15
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 1(x12)
csrrs x18, fflags, x0
fmsub.s f16, f19, f15, f14, rdn
csrrs x17, fflags, x0
fmaxm.d f16, f18, f15
csrrs x16, fflags, x0
rem x19, x16, x14
c.srli x14, 60
remuw x15, x14, x17
fmul.s f20, f15, f18, dyn
csrrs x19, fflags, x0
li x16, -3534926009516988932
csrrs x17, dpc, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x18
li x15, 8379100085684997476
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x14, instret, x15
li x12, 2415919070
fld f16, 16(x12)
csrrs x17, fflags, x0
fence.i
mulhsu x20, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f16, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -5763811637003800692
csrrw x17, instret, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x17, x15
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 12(sp)
fmul.d f13, f16, f18, dyn
csrrs x13, fflags, x0
c.subw x15, x13
c.xor x13, x15
fence.i
fmsub.s f19, f17, f14, f20, dyn
csrrs x14, fflags, x0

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