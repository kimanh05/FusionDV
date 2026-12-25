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
li x13, 0xb48a3fecdaffbd4b
li x14, 0x7db713bf3aa046d5
li x15, 0x6d7a72e35c7e992d
li x16, 0x8acc838595cc96ef
li x17, 0x2cc4aa946f7dbee7
li x18, 0xa40ff484ab89085f
li x19, 0x4fe7581b3f11acf6
li x20, 0xda7b2f9ab49e9516
li x8, 0x325965effffe36cf
fmv.d.x f13, x8
li x8, 0x6b0c69098b88c60f
fmv.d.x f14, x8
li x8, 0x65dfcdc6e02c7634
fmv.d.x f15, x8
li x8, 0xb0f0363e70cdcc30
fmv.d.x f16, x8
li x8, 0x5b3f3f31fd546484
fmv.d.x f17, x8
li x8, 0xd8af4a09578bddb
fmv.d.x f18, x8
li x8, 0x94a9e970898e02c3
fmv.d.x f19, x8
li x8, 0xdc48a9243bacbe0d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x588914ea28a73837
sd x10, 0(x9)
li x10, 0x9def67e40bebf6b9
sd x10, 8(x9)
li x10, 0x8c32a970db9753f9
sd x10, 16(x9)
li x10, 0x778e89dd402e8c56
sd x10, 24(x9)
li x10, 0x58814134dfd20b60
sd x10, 32(x9)
li x10, 0x74a8733e4c5db0ca
sd x10, 40(x9)
li x10, 0x8ad17d42443717d5
sd x10, 48(x9)
li x10, 0xda7754865b56e4a7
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
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x13
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x15, x20
fence orw, ir
li x17, -2978909197828773309
csrrw x17, mscratch, x17
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 41
li x15, 153
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrc x16, fcsr, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 2(x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 0(x9)
sltu x16, x18, x16
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f20, x18, rup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f20, 1.0
csrrs x20, fflags, x0
lui x19, 819200
remuw x18, x19, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srai x14, x18, 60
fltq.s x18, f13, f17
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x17
csrrs x15, fflags, x0
feq.s x14, f17, f20
csrrs x15, fflags, x0
csrrsi x14, mcause, 29
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x13, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.w.x f15, x14
csrrs x15, fflags, x0
fence.tso
fmv.x.w x14, f16
csrrs x19, fflags, x0
mulhu x13, x14, x13
c.ebreak
fleq.d x18, f19, f20
csrrs x19, fflags, x0
fmadd.s f16, f15, f15, f19, rdn
csrrs x14, fflags, x0
c.nop
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -6032711277258029189 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4862924482964513443 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f18, f17, f16, f14, dyn
csrrs x20, fflags, x0
fltq.d x18, f17, f16
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x14
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 14
fcvt.s.l f17, x18, rup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x13
xori x13, x20, -1391
fadd.s f17, f18, f13, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sraw x20, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srli x14, 20
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x15, x16
fence.i
fnmadd.d f14, f15, f20, f17, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.tso
li x12, 2415919041
fsd f18, 14(x12)
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x15, x14, x20
fence.i
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x14, x13
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 12(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
froundnx.s f20, f16, dyn
csrrs x15, fflags, x0
fsqrt.d f15, f16, rtz
csrrs x19, fflags, x0
c.addi x14, -30
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x13, fflags, x0
csrrci x18, fflags, 4
li x2, 2415919053
c.sdsp x20, 8(sp)
li x10, 2415919040
c.sw x15, 16(x10)
c.ebreak
li x11, 2415919036
c.ld x15, 0(x11)
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x16, x16
div x19, x18, x17
fsqrt.s f15, f17, dyn
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
xori x17, x14, -937
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, rtz
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x20
fnmadd.s f19, f19, f13, f18, rdn
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f19, f14, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f15, f20, f13
csrrs x20, fflags, x0
fleq.d x19, f18, f20
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919040
sd x18, 5(x9)
li x12, 2415919068
c.ld x13, 8(x12)
fence.i
csrrci x14, dcsr, 19
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand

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