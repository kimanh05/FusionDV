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
li x13, 0x13ec847a18f3dc66
li x14, 0x7e784756db3547ee
li x15, 0xb75ef1b0a90485e
li x16, 0x3001a0ad214cbcbf
li x17, 0x3d61cdd91d4e0f41
li x18, 0x9db3eaa9bce64e98
li x19, 0xa46c096ab83f6e54
li x20, 0x78580d52f80fcf29
li x8, 0xba8754dee3c98fe9
fmv.d.x f13, x8
li x8, 0xfdebe6d877eade81
fmv.d.x f14, x8
li x8, 0x79a5cabdddc0ab1d
fmv.d.x f15, x8
li x8, 0x3fcf861f8ad817a9
fmv.d.x f16, x8
li x8, 0x72c142fe4c887031
fmv.d.x f17, x8
li x8, 0x5c871cbd4b58ee4e
fmv.d.x f18, x8
li x8, 0xcf86d130501f919
fmv.d.x f19, x8
li x8, 0xe7907da14a7e3416
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9e29884dca554287
sd x10, 0(x9)
li x10, 0xf563d04475f24bb3
sd x10, 8(x9)
li x10, 0x96d16fbeadf6b7f
sd x10, 16(x9)
li x10, 0x9b7aff7c15062098
sd x10, 24(x9)
li x10, 0x34d1a7d25a6e623
sd x10, 32(x9)
li x10, 0xebcc1b1d06fb5ee2
sd x10, 40(x9)
li x10, 0x9f4830d87b8dbba9
sd x10, 48(x9)
li x10, 0x3887fdf8d2f6ed2f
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
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f14, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x14, f20, f20
csrrs x15, fflags, x0
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
li x19, 16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x16, mcause, x19
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x20, x16
fence.i
fcvt.wu.s x19, f16, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f20, f15, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addiw x13, -31
li x2, 2415919054
c.swsp x18, 8(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x16, x14, x16
fence.i
fsub.d f14, f15, f19, dyn
csrrs x19, fflags, x0
c.addi x19, -20
csrrwi x15, mscratch, 20
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvtmod.w.d x20, f17, rtz
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -8240104144909466166 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 6361422389410600968 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 10(x8)
fadd.d f15, f14, f19, rne
csrrs x17, fflags, x0
csrrwi x13, fflags, 12
mulw x15, x19, x20
fclass.s x16, f20
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.lu f15, x13, dyn
csrrs x13, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 4(x11)
csrrs x15, fflags, x0
c.li x13, 31
addiw x20, x16, -354
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, -11
fleq.d x14, f18, f13
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fence.i
li x17, -8010008904713541427
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x14, mtval2, x17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x15, x16
c.subw x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x13, x17, x18
fle.d x14, f13, f19
csrrs x19, fflags, x0
fmsub.d f18, f15, f20, f15, dyn
csrrs x17, fflags, x0
fminm.d f13, f15, f14
csrrs x20, fflags, x0
xor x20, x19, x18
fnmadd.s f14, f19, f16, f18, dyn
csrrs x18, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 0(sp)
fmadd.d f18, f19, f17, f20, rtz
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -29
divu x13, x17, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
or x20, x14, x20
li x12, 2415919054
fsd f18, 2(x12)
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 38
fleq.d x17, f13, f15
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x13, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f18, f13, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.d x16, f16, f14
csrrs x20, fflags, x0
csrrwi x20, dscratch0, 18
fence.i
fence irw, io
divu x20, x19, x15
flt.s x19, f14, f13
csrrs x20, fflags, x0
or x15, x19, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f17, 16.0
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x14, x20, -29
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x13
fclass.s x13, f17
csrrs x13, fflags, x0
fence.i
fence iw, ow
li x17, 1091057216
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x13, dcsr, x17
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 4(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x14
fround.d f19, f14, rdn
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x18
c.addiw x15, 9
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f13, f16, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.d f20, f13, f19
csrrs x17, fflags, x0
li x8, 2415919054
lb x17, 10(x8)
divu x16, x20, x19
c.addi x13, -17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 6
fltq.d x15, f19, f13
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand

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