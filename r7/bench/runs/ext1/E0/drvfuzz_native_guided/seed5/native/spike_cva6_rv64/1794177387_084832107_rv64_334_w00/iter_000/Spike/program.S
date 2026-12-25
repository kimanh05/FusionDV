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
li x13, 0xd1c464d1b87eb17a
li x14, 0xbc8363c84addea95
li x15, 0xb4b59c12060395db
li x16, 0x848e7a8a37635bc5
li x17, 0xb5e182b1588db963
li x18, 0x71caaabd6bf1c12d
li x19, 0x29fdfdb0a6966178
li x20, 0x1ae87fe0e85cb527
li x8, 0x7c9841650e79ac4
fmv.d.x f13, x8
li x8, 0x6cc7341b49026355
fmv.d.x f14, x8
li x8, 0x639445a3b57c955b
fmv.d.x f15, x8
li x8, 0x53c71b68f37c813d
fmv.d.x f16, x8
li x8, 0x675a365053245cfb
fmv.d.x f17, x8
li x8, 0x235ab24bb0285fdf
fmv.d.x f18, x8
li x8, 0x9149d5b44f184887
fmv.d.x f19, x8
li x8, 0x4224798b1404f963
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3234d976718e686b
sd x10, 0(x9)
li x10, 0x6951695a9892523a
sd x10, 8(x9)
li x10, 0xea96abb72131e7c
sd x10, 16(x9)
li x10, 0x9c1aa521ada8996
sd x10, 24(x9)
li x10, 0x6f9d6faa3910aa84
sd x10, 32(x9)
li x10, 0xec5913b0f9d79c8c
sd x10, 40(x9)
li x10, 0x88a76c1bb42a7729
sd x10, 48(x9)
li x10, 0x99f734c6253dee40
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
add x14, x20, x15
fmv.d.x f17, x16
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.d f13, f13, f18, f19, dyn
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x20, -17
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhsu x20, x19, x18
c.add x15, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x16
fence.i
li x9, 2415919041
sd x13, 9(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f15, f13, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f16, f13, f19
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x15, 6
c.srai x15, 42
fltq.s x18, f15, f18
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 14(x10)
slliw x16, x13, 23
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x13, 8
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f16, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 1(x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x15, x17, x17
fence.i
fmv.w.x f19, x19
csrrs x13, fflags, x0
fminm.s f17, f18, f17
csrrs x13, fflags, x0
li x9, 2415919047
lbu x14, 16(x9)
csrrwi x14, cycle, 1
fence.i
xor x20, x19, x13
fcvt.wu.d x16, f17, rup
csrrs x15, fflags, x0
fmaxm.s f20, f14, f17
csrrs x18, fflags, x0
fence.i
li x11, 2415919068
ld x18, 5(x11)
fminm.s f20, f17, f13
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.d f13, f20, dyn
csrrs x15, fflags, x0
c.mv x13, x17
remw x18, x13, x13
fsqrt.s f19, f18, rup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 7623798006198750184 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -7600894706556505417 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x20, x19
fence.i
fmin.s f13, f15, f13
csrrs x15, fflags, x0
c.addw x14, x15
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x14, x18
fmaxm.s f16, f18, f16
csrrs x14, fflags, x0
mulhu x13, x18, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x18, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rne
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x13, rne
csrrs x16, fflags, x0
addiw x18, x14, -230
fli.s f13, 0x1.0p-3
csrrs x18, fflags, x0
c.add x17, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x13, x13
fltq.d x16, f16, f15
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 0(x11)
csrrs x14, fflags, x0
li x10, 2415919040
lw x17, 5(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 55
fence.i
sraw x15, x13, x15
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 14(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f20, f16, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhu x15, x13, x18
fence.tso
li x12, 2415919072
fld f14, 13(x12)
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919040
c.sdsp x19, 16(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x17, x20, -568
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 0(sp)
c.subw x13, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x20, x16
fence.i
fround.s f17, f17, rdn
csrrs x13, fflags, x0
li x2, 2415919066
c.lwsp x15, 16(sp)
add x19, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x17, x13, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x19, -4165804929762998560
csrrw x17, dpc, x19
fence.i
fsub.s f13, f20, f19, rne
csrrs x16, fflags, x0
fsub.s f14, f14, f16, rtz
csrrs x14, fflags, x0
fminm.d f15, f17, f20
csrrs x17, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 13(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
andi x19, x17, -1983
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x16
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