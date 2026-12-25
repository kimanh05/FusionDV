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
li x13, 0xe90149d9cb100e
li x14, 0x2d7dbb74217b1b20
li x15, 0x66cd7f2e3ba06e80
li x16, 0xe2b4a76c7f9b91a6
li x17, 0x119048c4b91d7bc8
li x18, 0x112a1957938894f4
li x19, 0xec628f5a4596ff27
li x20, 0x62d7a286a32ca8f2
li x8, 0x7b8056486edf6ddd
fmv.d.x f13, x8
li x8, 0xdfa17a066aa1a433
fmv.d.x f14, x8
li x8, 0xadf36270a2c4f744
fmv.d.x f15, x8
li x8, 0xe800161d6a26d1ae
fmv.d.x f16, x8
li x8, 0xb2cc6107e9b6ae
fmv.d.x f17, x8
li x8, 0x7d2989f1437aa4cb
fmv.d.x f18, x8
li x8, 0x51eb6e12dc6f7198
fmv.d.x f19, x8
li x8, 0x322cf2a9539c6b38
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5996d819d47cbc80
sd x10, 0(x9)
li x10, 0x7f055d21f0ea2189
sd x10, 8(x9)
li x10, 0x99fc98f0a2aaa4e9
sd x10, 16(x9)
li x10, 0x4b3a73ecde6dcfc6
sd x10, 24(x9)
li x10, 0x47098f7c8a760990
sd x10, 32(x9)
li x10, 0x912c5f7e80a1c0e4
sd x10, 40(x9)
li x10, 0xe6c8c88ce13e956b
sd x10, 48(x9)
li x10, 0x36c10e7bee82e87f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
fcvt.w.s x19, f17, rdn
csrrs x14, fflags, x0
fnmsub.s f13, f13, f17, f16, rdn
csrrs x14, fflags, x0
fence.i
fence.i
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 12(sp)
fli.d f14, 128.0
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x13, rdn
csrrs x18, fflags, x0
li x2, 2415919068
c.sdsp x14, 16(sp)
fmin.s f18, f19, f14
csrrs x16, fflags, x0
sub x15, x17, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x19, x20, 4
csrrci x20, frm, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -6940460819191527008 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2832226339125498818 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f18, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.s f14, f19, f15, f13, rne
csrrs x15, fflags, x0
c.addiw x15, -6
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.d f15, f17, f19
csrrs x13, fflags, x0
fence.i
li x8, 2415919037
lh x19, 3(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f16, f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addiw x19, -24
fcvt.d.s f15, f13
csrrs x17, fflags, x0
fltq.s x14, f17, f13
csrrs x14, fflags, x0
c.ebreak
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x15, x17
fmaxm.s f18, f14, f13
csrrs x15, fflags, x0
fcvt.wu.s x16, f17, rne
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x19, x15
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.d f16, f13, f17
csrrs x20, fflags, x0
fmv.w.x f20, x16
csrrs x19, fflags, x0
addw x19, x20, x16
c.nop
fcvt.d.w f18, x18
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.sub x14, x13
remu x16, x18, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 4(sp)
li x10, 2415919047
c.ld x13, 8(x10)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
fmv.d.x f15, x20
csrrs x15, fflags, x0
and x16, x18, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
addi x17, x19, -33
fmul.s f15, f15, f18, rdn
csrrs x16, fflags, x0
fsub.s f17, f18, f15, dyn
csrrs x13, fflags, x0
li x9, 2415919056
lw x17, 3(x9)
li x2, 2415919032
c.sdsp x15, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.tso
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x20, x16, x19
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x15, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f13, nan
csrrs x17, fflags, x0
fence.i
c.slli x15, 48
c.slli x13, 62
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919034
fsw f14, 3(x11)
csrrs x13, fflags, x0
or x19, x15, x16
csrrsi x20, frm, 7
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x19, fflags, x0
divuw x18, x19, x19
fminm.s f14, f16, f18
csrrs x17, fflags, x0
fence.i
li x9, 2415919070
lw x17, 0(x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x13
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 0(x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 26
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x16, x19, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli x20, x15, 15
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x15, x17
fli.d f13, 0.375
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919060
c.ld x13, 16(x11)
divu x13, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
xor x19, x17, x15
c.addiw x16, 6
fcvtmod.w.d x20, f13, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup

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