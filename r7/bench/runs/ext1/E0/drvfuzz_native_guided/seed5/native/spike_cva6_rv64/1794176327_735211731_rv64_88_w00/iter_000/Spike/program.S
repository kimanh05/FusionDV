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
li x13, 0xd84f453c2af8271
li x14, 0xfdb4511ea643e125
li x15, 0xd4b7ca62db8ff803
li x16, 0x64c0b9b683d7066b
li x17, 0x762e8e2878fe0d6d
li x18, 0x63c86d10d3dd2275
li x19, 0xef368b4631cc8b82
li x20, 0x5c8b4d80a6c4557c
li x8, 0xc4ac1d0b1b9384ef
fmv.d.x f13, x8
li x8, 0x48762708aa7e77a
fmv.d.x f14, x8
li x8, 0x56ae0c7c1afbcb20
fmv.d.x f15, x8
li x8, 0x6410541ad0c3b935
fmv.d.x f16, x8
li x8, 0xd5bdab04eeabb459
fmv.d.x f17, x8
li x8, 0xbc781c19c9b3f858
fmv.d.x f18, x8
li x8, 0x3f11eaaa4d37fa61
fmv.d.x f19, x8
li x8, 0x6d07b054d205afae
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc1738ae9d4220df1
sd x10, 0(x9)
li x10, 0xc09ad42228df0361
sd x10, 8(x9)
li x10, 0xc1dd65c910ecf0db
sd x10, 16(x9)
li x10, 0x69e8d26edd4a0229
sd x10, 24(x9)
li x10, 0xbb67e180a0d2ddff
sd x10, 32(x9)
li x10, 0x393b8c00b1a85d4e
sd x10, 40(x9)
li x10, 0xa68b4836d271a56
sd x10, 48(x9)
li x10, 0xc09cef7a775276bb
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
csrrsi x19, mscratch, 6
fmv.x.w x20, f16
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addiw x14, -4
mulhu x13, x14, x20
fround.s f19, f13, rdn
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x17, x14
fsgnj.s f19, f13, f15
csrrs x14, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x11)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 16(x12)
csrrs x13, fflags, x0
remu x19, x16, x18
li x11, 2415919033
lh x20, 1(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 7077832670275975631
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x13, mtval2, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.w f14, x17, dyn
csrrs x17, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 3(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x14, x17, x17
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x14, f19, f19
csrrs x14, fflags, x0
fnmadd.d f13, f19, f19, f16, rtz
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x19, x19
mulhsu x15, x16, x20
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 13(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x19, x15, x15
mulhu x19, x14, x20
fdiv.s f15, f20, f17, rtz
csrrs x20, fflags, x0
csrrwi x15, fcsr, 22
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, rmm
csrrs x13, fflags, x0
c.nop
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f16, f19, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, -1944
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x16, x17
fence.i
li x10, 2415919033
c.lw x15, 4(x10)
fmsub.s f14, f19, f17, f20, rtz
csrrs x20, fflags, x0
li x12, 2415919056
fsd f15, 4(x12)
csrrs x19, fflags, x0
fle.s x16, f17, f17
csrrs x20, fflags, x0
fminm.s f17, f16, f19
csrrs x15, fflags, x0
li x8, 2415919047
lhu x15, 4(x8)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x9)
fclass.s x17, f15
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.slli x20, 5
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x12)
fround.d f15, f16, rtz
csrrs x15, fflags, x0
remuw x18, x13, x13
fminm.s f20, f13, f14
csrrs x16, fflags, x0
fsgnjn.d f16, f14, f13
csrrs x16, fflags, x0
c.or x15, x13
fence.i
slli x20, x20, 52
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x20
add x13, x18, x14
addiw x13, x20, 1960
fcvt.d.lu f16, x20, rdn
csrrs x20, fflags, x0
fminm.d f15, f18, f18
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, rne
csrrs x15, fflags, x0
li x13, 6719218983263800051
csrrw x14, cycle, x13
fmadd.d f15, f16, f20, f17, dyn
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x14
fmul.d f13, f18, f15, rup
csrrs x20, fflags, x0
addw x16, x15, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x15
fnmadd.s f13, f20, f16, f17, rup
csrrs x19, fflags, x0
li x12, 2415919065
fsw f16, 14(x12)
csrrs x17, fflags, x0
srai x14, x16, 52
fmsub.s f17, f17, f13, f18, rdn
csrrs x20, fflags, x0
mulhsu x16, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2081931711 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 21
li x20, -1 # SDModel boundary_value: integer boundary operand
and x16, x20, x18
fence.i
addiw x17, x15, 605
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x17
fence.i
fle.s x20, f16, f16
csrrs x17, fflags, x0
fmin.d f15, f16, f14
csrrs x15, fflags, x0
fence.i
li x11, 2415919033
lhu x18, 13(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919059
c.swsp x15, 8(sp)
fle.d x16, f16, f20
csrrs x13, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 4(x11)
csrrs x15, fflags, x0
fence.i
fence.i
c.slli x20, 17
li x2, 2415919040
c.swsp x18, 8(sp)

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