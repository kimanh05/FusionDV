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
li x13, 0xe43f3af0969212e0
li x14, 0xde5ee063c24de097
li x15, 0x6846d36a5bde137f
li x16, 0x16fe436aa299338d
li x17, 0x8bb2f904edb764d4
li x18, 0x1aa33b93eb4bc30e
li x19, 0x202e3d01d4967ca6
li x20, 0xb037aca8c32cdff1
li x8, 0xb6c1158e817d6fe6
fmv.d.x f13, x8
li x8, 0x229f5b2f480a0d6b
fmv.d.x f14, x8
li x8, 0x5df839e224beaebd
fmv.d.x f15, x8
li x8, 0x94d91a72d200570a
fmv.d.x f16, x8
li x8, 0xe546d7479efa1e54
fmv.d.x f17, x8
li x8, 0xe94f89ec1fd4652e
fmv.d.x f18, x8
li x8, 0x917da227b22650d3
fmv.d.x f19, x8
li x8, 0x722da625601b6cbd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x480ad04eb5212f71
sd x10, 0(x9)
li x10, 0xf7656399c7d154f2
sd x10, 8(x9)
li x10, 0xc22bd0a55efe5864
sd x10, 16(x9)
li x10, 0xa44ac168d46da12f
sd x10, 24(x9)
li x10, 0x5e16f95f98229fc2
sd x10, 32(x9)
li x10, 0x28dea83d4e0be2a
sd x10, 40(x9)
li x10, 0x93c4b4604c1a93e5
sd x10, 48(x9)
li x10, 0xe3e99ddae471f067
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
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
feq.d x15, f14, f14
csrrs x18, fflags, x0
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addiw x18, 22
or x15, x14, x20
c.addiw x13, 13
c.addiw x13, 25
sltu x15, x14, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x15, x18
addw x18, x14, x18
csrrwi x17, mtval, 18
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x13
div x14, x15, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x16, x18, x17
li x2, 2415919050
c.lwsp x19, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.lu f16, x18, rtz
csrrs x16, fflags, x0
fminm.d f20, f13, f20
csrrs x14, fflags, x0
fclass.d x17, f19
csrrs x20, fflags, x0
fmaxm.d f20, f14, f19
csrrs x15, fflags, x0
fsgnjn.d f14, f15, f20
csrrs x17, fflags, x0
srli x14, x17, 28
fltq.d x13, f17, f15
csrrs x16, fflags, x0
c.andi x15, -23
fcvt.lu.s x14, f16, rdn
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x17
csrrs x14, fflags, x0
li x10, 2415919042
lh x13, 14(x10)
csrrwi x14, mcause, 29
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f16, f17, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x13, x15
fence.i
srl x18, x19, x15
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f14, 0x1.0p-3
csrrs x16, fflags, x0
c.lui x18, 0xffffb
divw x18, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 1074278724
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x18, dcsr, x20
fsgnjn.s f13, f14, f20
csrrs x15, fflags, x0
div x19, x16, x19
li x18, 1090524740
csrrw x18, dcsr, x18
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.s f14, f14, f16, f18, rdn
csrrs x19, fflags, x0
fcvt.lu.s x16, f19, rdn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x18, 0xb
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x18, x19
fence.i
fnmsub.s f17, f16, f16, f13, rup
csrrs x18, fflags, x0
fence.i
remuw x16, x14, x18
feq.d x14, f16, f20
csrrs x18, fflags, x0
fminm.s f14, f18, f15
csrrs x18, fflags, x0
fle.s x20, f13, f16
csrrs x16, fflags, x0
fence.i
li x8, 2415919035
c.sd x13, 8(x8)
li x10, 2415919058
ld x15, 2(x10)
and x19, x16, x19
fcvt.d.l f15, x13, rup
csrrs x20, fflags, x0
csrrci x15, mscratch, 0
csrrsi x16, frm, 7
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f14, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fround.s f17, f14, rup
csrrs x13, fflags, x0
fround.s f15, f18, rtz
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
remu x14, x17, x17
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x16
fnmsub.s f17, f13, f15, f13, rdn
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srai x16, x14, 60
c.srli x13, 18
li x12, 2415919056
c.sw x13, 0(x12)
sub x16, x13, x14
li x2, 2415919041
c.sdsp x18, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x20, fflags, x0
fltq.d x14, f20, f17
csrrs x15, fflags, x0
sub x16, x14, x20
mulhsu x19, x17, x15
fsgnjn.s f18, f17, f18
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srli x14, 33
fcvt.l.d x17, f19, rtz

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