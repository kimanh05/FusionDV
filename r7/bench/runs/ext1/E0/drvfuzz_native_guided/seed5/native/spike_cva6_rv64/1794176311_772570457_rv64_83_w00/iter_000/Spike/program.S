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
li x13, 0x4b62b500a88b3dca
li x14, 0x82d871534648d4fc
li x15, 0xaf6475bd06e8fe5
li x16, 0xbc0edae27c1dc100
li x17, 0x9c2ac30e2e58ee5
li x18, 0x296f9a7a6574c01
li x19, 0xdd647add10c8044d
li x20, 0x1b0935bfb40e7016
li x8, 0x786e00e672f6c9f3
fmv.d.x f13, x8
li x8, 0xbddea81b1308467d
fmv.d.x f14, x8
li x8, 0xf0197bda44f91d49
fmv.d.x f15, x8
li x8, 0xf73561ba66dffbfa
fmv.d.x f16, x8
li x8, 0xa59779528125569f
fmv.d.x f17, x8
li x8, 0xa3dbfe7572593633
fmv.d.x f18, x8
li x8, 0x8d8e228018239599
fmv.d.x f19, x8
li x8, 0x3e3d7715a530ed07
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd79851028a38aaa3
sd x10, 0(x9)
li x10, 0x99a2663c90126a2f
sd x10, 8(x9)
li x10, 0x21aa9817f1159b8
sd x10, 16(x9)
li x10, 0x8729294915c802f2
sd x10, 24(x9)
li x10, 0x2ed426e4df34f056
sd x10, 32(x9)
li x10, 0xabd550b436fc321d
sd x10, 40(x9)
li x10, 0x16ac8fd7ab72ecbf
sd x10, 48(x9)
li x10, 0x49a745c5b127145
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
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 1(x10)
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x20, dyn
csrrs x19, fflags, x0
fclass.s x16, f19
csrrs x20, fflags, x0
fsgnj.d f16, f16, f16
csrrs x15, fflags, x0
fence.i
li x11, 2415919039
ld x16, 6(x11)
li x19, 128
csrrc x17, fcsr, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x15
fclass.s x15, f20
csrrs x13, fflags, x0
mulh x16, x19, x19
fence.i
fclass.d x14, f16
csrrs x16, fflags, x0
c.li x16, -30
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f17, f20, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.s f14, f13, f13, f17, rdn
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x15, x16, 1684
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fmul.d f19, f17, f18, rne
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x16, x13, 20
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x18, x20, 42
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x20, x19, 24
csrrsi x19, fcsr, 6
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x17, f19, f14
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.add x18, x15
fcvt.s.d f15, f19, rne
csrrs x14, fflags, x0
mulhu x15, x15, x14
fnmadd.s f14, f14, f18, f18, rup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x18, 54
remw x15, x17, x16
fence.i
fence.i
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 3(x11)
srlw x16, x17, x15
remuw x18, x14, x13
mulhsu x19, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.s f17, f14, rne
csrrs x17, fflags, x0
fcvt.w.s x13, f15, rup
csrrs x19, fflags, x0
flt.s x18, f18, f16
csrrs x16, fflags, x0
c.addiw x17, -6
fence.i
feq.d x14, f13, f13
csrrs x13, fflags, x0
csrrwi x15, dscratch1, 12
fence.i
li x11, 2415919041
lh x17, 3(x11)
divu x16, x16, x15
fence.i
fsgnjn.s f17, f13, f20
csrrs x19, fflags, x0
c.sub x15, x15
c.li x16, -19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.wu f13, x15
csrrs x20, fflags, x0
remu x15, x18, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
addi x17, x16, -195
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919055
sw x17, 8(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -3750752292686620412 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1143322636704526079 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f19, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f19, f20, f15
csrrs x17, fflags, x0
subw x13, x17, x14
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 4(x10)
csrrs x15, fflags, x0
fmsub.d f19, f14, f13, f13, rup
csrrs x16, fflags, x0
li x14, 983310595403986940
csrrc x16, dpc, x14
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x14, x14
c.slli x18, 10
rem x15, x20, x17
fsub.d f20, f20, f19, dyn
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x20, x16, -441
divuw x14, x18, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x15, x15, x17
fence.i
c.sub x13, x14
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 12(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f17, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltu x15, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x14, 52
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.s f18, f18
csrrs x13, fflags, x0
c.srai x14, 52
fsub.d f16, f14, f14, rup
csrrs x18, fflags, x0
fmaxm.s f13, f15, f16
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x18, x16, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x20, x16
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 7(x8)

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