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
li x13, 0xa3f8fbf8b2be8537
li x14, 0x45b89b4cd7a10b09
li x15, 0xfed99ffaed05016f
li x16, 0x621cfbc538cc409a
li x17, 0x9300be6b54bed7e5
li x18, 0xd4cf73fa4380798a
li x19, 0xc75603fe5af5b99f
li x20, 0x2289af3486829059
li x8, 0x6d176d0594f325c
fmv.d.x f13, x8
li x8, 0x5227200e6325c743
fmv.d.x f14, x8
li x8, 0xccec21cd922b0737
fmv.d.x f15, x8
li x8, 0xe38f014941df824b
fmv.d.x f16, x8
li x8, 0x7cc1757cd0eb62e6
fmv.d.x f17, x8
li x8, 0xeaeecff35bddb749
fmv.d.x f18, x8
li x8, 0xafdb9b1a2721edbd
fmv.d.x f19, x8
li x8, 0xed34d95843490135
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6cac615cd2b6313f
sd x10, 0(x9)
li x10, 0xef1ead27e03b6a7
sd x10, 8(x9)
li x10, 0xb7db388a05028447
sd x10, 16(x9)
li x10, 0xc9939b22de6d8698
sd x10, 24(x9)
li x10, 0x5944db8afa501099
sd x10, 32(x9)
li x10, 0x1640e6ce429e453e
sd x10, 40(x9)
li x10, 0xf49c5414342c9562
sd x10, 48(x9)
li x10, 0x363d530edac254ea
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
sraiw x14, x18, 1
fle.s x13, f20, f15
csrrs x14, fflags, x0
fcvt.l.s x16, f17, dyn
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x14, x17, x17
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x14, x20
li x11, 2415919061
lwu x14, 7(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x19, x18, 35
sraw x16, x14, x16
c.add x19, x15
fence.i
fence.i
mulh x14, x14, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.d f18, f20, f20, rup
csrrs x14, fflags, x0
fcvt.d.l f15, x19, rmm
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x17, x18
froundnx.s f15, f14, rne
csrrs x18, fflags, x0
xori x15, x17, 260
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x10)
remuw x17, x18, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
sra x15, x14, x18
fcvt.s.l f13, x13, rmm
csrrs x19, fflags, x0
c.addw x15, x14
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x13, x19
fminm.s f20, f16, f15
csrrs x19, fflags, x0
c.sub x15, x13
divu x15, x19, x17
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fminm.d f20, f15, f15
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x17, fflags, x0
li x2, 2415919055
c.ldsp x16, 0(sp)
sub x14, x15, x18
mulw x13, x13, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x14, x14, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sll x15, x16, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x17, -11
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f14, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x16, dpc, 2
li x10, 2415919056
c.ld x14, 8(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x13, -254
xori x17, x15, -1987
fsgnj.s f14, f16, f16
csrrs x17, fflags, x0
fmax.s f15, f16, f17
csrrs x14, fflags, x0
li x11, 2415919053
fld f16, 2(x11)
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x15, rne
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x18, x20, x17
fmaxm.d f13, f19, f15
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, rmm
csrrs x18, fflags, x0
srl x16, x15, x17
fence.i
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 10(x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x20, rtz
csrrs x13, fflags, x0
fadd.s f17, f13, f16, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mul x15, x20, x16
fence.i
fcvt.wu.s x17, f19, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f17, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.d x16, f19, f20
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.d f13, f20, f14, rtz
csrrs x17, fflags, x0
c.xor x14, x15
srliw x16, x20, 27
fcvt.lu.s x14, f14, rdn
csrrs x19, fflags, x0
fmv.d.x f20, x14
csrrs x16, fflags, x0
c.mv x13, x19
fleq.s x13, f19, f13
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x16, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.d x20, f19, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x15, x14
csrrwi x13, dpc, 5
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 16(sp)
li x9, 2415919047
sb x17, 15(x9)
fnmsub.d f20, f15, f19, f18, dyn
csrrs x20, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0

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