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
li x13, 0x29d85436d666206a
li x14, 0x3d2f436bac9e6e6
li x15, 0xa76cbcae405e9e58
li x16, 0xedf7904fe7c9df0
li x17, 0xc3a5220d1fe87b99
li x18, 0x194a05bc69595523
li x19, 0xcd60996b925926e6
li x20, 0x7014da13def97a9f
li x8, 0x3893738621e00b09
fmv.d.x f13, x8
li x8, 0x4bb23dbd42ad1ac5
fmv.d.x f14, x8
li x8, 0xcb0ff33834767fd9
fmv.d.x f15, x8
li x8, 0xd612529cc0be71c2
fmv.d.x f16, x8
li x8, 0x8ab70b08718b124d
fmv.d.x f17, x8
li x8, 0x349bad3d61896137
fmv.d.x f18, x8
li x8, 0x7f822481b73cd2fe
fmv.d.x f19, x8
li x8, 0xdac58b328ce4479a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x48d31d9524394162
sd x10, 0(x9)
li x10, 0xb4130d1db6876411
sd x10, 8(x9)
li x10, 0xbbd3464517eddc17
sd x10, 16(x9)
li x10, 0xf9d3c58650068eb6
sd x10, 24(x9)
li x10, 0xa56f201d6b680133
sd x10, 32(x9)
li x10, 0x8153ff8f64cf8d5f
sd x10, 40(x9)
li x10, 0xec46ec4b214e2ffb
sd x10, 48(x9)
li x10, 0xedc680e2e7ec2bec
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f19, f16, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 16(x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x18
fence.i
fcvt.wu.s x16, f17, rne
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2001982156 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1243163420 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f19, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x16, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f19, f18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.d f20, f13, f17, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1501510716 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3452819850 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f15, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x19, 1
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x15, frm, x19
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 16(x9)
csrrs x13, fflags, x0
fcvt.s.lu f20, x18, rmm
csrrs x18, fflags, x0
li x10, 2415919035
lh x16, 10(x10)
fmul.s f20, f19, f16, dyn
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x20, x16, -9
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x20, x18
fleq.s x15, f17, f17
csrrs x14, fflags, x0
sllw x19, x19, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x20, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x13, rmm
csrrs x14, fflags, x0
sltu x19, x16, x13
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 2(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x14
c.lui x14, 0x9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919041
fld f17, 3(x11)
csrrs x15, fflags, x0
remuw x17, x20, x16
fadd.d f14, f20, f17, dyn
csrrs x16, fflags, x0
csrrwi x16, frm, 30
fence.i
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sllw x20, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.d f16, f18, f20
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f15, f14, f17
csrrs x17, fflags, x0
c.addiw x19, 29
c.slli x17, 44
csrrci x19, time, 31
fmv.x.d x19, f17
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x17, x13, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919072
lwu x20, 16(x10)
fleq.d x14, f15, f13
csrrs x18, fflags, x0
fcvt.w.d x19, f15, rdn
csrrs x13, fflags, x0
fnmsub.d f20, f14, f16, f18, dyn
csrrs x15, fflags, x0
c.li x17, 19
fmv.x.w x13, f13
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x15
c.addi x14, 4
c.xor x15, x14
fcvt.w.d x13, f15, dyn
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x17, x13, 20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x19, x19
remuw x15, x20, x14
mulhsu x18, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrsi x16, dcsr, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x15, x14
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 6(x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sra x20, x19, x20
c.andi x13, -17
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
mulh x14, x16, x18
fsqrt.d f14, f13, rtz
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fence.i
c.or x15, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x17, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmv.d.x f18, x19
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand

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