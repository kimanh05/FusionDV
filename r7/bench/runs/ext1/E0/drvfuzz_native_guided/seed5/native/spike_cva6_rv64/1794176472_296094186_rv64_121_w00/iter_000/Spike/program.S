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
li x13, 0xf8404b9029e12b08
li x14, 0xb8e4e84887a73741
li x15, 0x68c2c7692ef3a2f6
li x16, 0x7e880378478a6dec
li x17, 0xdfd3a58947839584
li x18, 0xd68294c5c6ca1c55
li x19, 0x846643ce31d48285
li x20, 0xf7f777b13c7a1c70
li x8, 0x3b8ddb5b537b6b5
fmv.d.x f13, x8
li x8, 0xffd8dc7da16a22ec
fmv.d.x f14, x8
li x8, 0xff48f81eafcc8c5d
fmv.d.x f15, x8
li x8, 0xc525c94169f0e688
fmv.d.x f16, x8
li x8, 0xc34b7cad2f9cde62
fmv.d.x f17, x8
li x8, 0x8c8bd2cc8e02f224
fmv.d.x f18, x8
li x8, 0x802cb35e76cd355b
fmv.d.x f19, x8
li x8, 0x37d670a132af19a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1ae2333c23bd3b8b
sd x10, 0(x9)
li x10, 0xb5817800011fc541
sd x10, 8(x9)
li x10, 0x8982379cc95687a5
sd x10, 16(x9)
li x10, 0xb0cd7acd80a8e46f
sd x10, 24(x9)
li x10, 0xbe2302b59ea76d4e
sd x10, 32(x9)
li x10, 0xb8ddf0d0565ed249
sd x10, 40(x9)
li x10, 0x2dbe5c9e468f5a1d
sd x10, 48(x9)
li x10, 0x2d3f11e843abe82f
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
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x15, x13
c.addi16sp sp, 16
fsgnjn.s f14, f20, f15
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x18
fence.i
li x11, 2415919041
sw x15, 13(x11)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x17, x20
fmaxm.s f20, f15, f15
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x19, 26
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
fli.s f17, 65536.0
csrrs x17, fflags, x0
fleq.s x20, f20, f20
csrrs x13, fflags, x0
froundnx.d f13, f13, rmm
csrrs x13, fflags, x0
fmax.d f17, f17, f15
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.w f13, x14, dyn
csrrs x16, fflags, x0
fence iw, or
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
subw x13, x18, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 0(x9)
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x20, x14
fmax.s f20, f20, f15
csrrs x15, fflags, x0
feq.d x18, f14, f14
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x20, x13
fdiv.s f18, f19, f15, rne
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 59
fence.i
fmul.d f14, f18, f13, rtz
csrrs x20, fflags, x0
rem x17, x20, x18
li x2, 2415919039
c.sdsp x18, 8(sp)
sllw x14, x18, x20
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x13, 31
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919037
lh x13, 14(x10)
fli.d f16, 0x1.0p-7
csrrs x13, fflags, x0
fence.i
mul x14, x17, x15
sraw x20, x14, x20
fminm.s f18, f13, f17
csrrs x13, fflags, x0
fence.i
fli.d f16, 2.0
csrrs x13, fflags, x0
csrrsi x14, dscratch1, 3
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.or x13, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f13, f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 11(x8)
csrrs x14, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 3(x9)
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x13
c.ebreak
li x16, 1 # SDModel boundary_value: integer boundary operand
srai x19, x16, 41
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
fence.i
fcvt.lu.s x16, f17, dyn
csrrs x14, fflags, x0
c.lui x15, 0x1e
fence.i
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 0(sp)
and x16, x14, x15
mulh x13, x20, x14
fnmsub.d f15, f14, f14, f14, dyn
csrrs x18, fflags, x0
slt x13, x13, x19
fmv.w.x f20, x18
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x17
xor x13, x19, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x9)
c.addw x15, x14
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 8(x9)
srl x18, x16, x16
mulh x20, x18, x18
fsgnj.d f15, f16, f19
csrrs x15, fflags, x0
fadd.d f16, f18, f17, dyn
csrrs x13, fflags, x0
remuw x16, x15, x15
li x10, 2415919050
sb x17, 12(x10)
fsqrt.d f20, f14, rdn
csrrs x20, fflags, x0
srl x15, x19, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f13, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.d f20, f18, f18
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 38
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919058
c.swsp x16, 0(sp)
divuw x17, x16, x19
fclass.s x19, f16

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