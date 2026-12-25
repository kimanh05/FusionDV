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
li x13, 0x4af17f4ecf7cb5ab
li x14, 0xe7a2f4a4ae5dd3
li x15, 0xb9d8a3a886e3a5
li x16, 0x83bcc81810dd4d3f
li x17, 0x8d522969134bcd78
li x18, 0x60785bbf034414d0
li x19, 0xd2e64e530a7d48d4
li x20, 0x6dd71b867de6ae31
li x8, 0xcdc6bfd669a1c77
fmv.d.x f13, x8
li x8, 0x4d0bd05e153e5c1c
fmv.d.x f14, x8
li x8, 0xaa5290a3a1584a6e
fmv.d.x f15, x8
li x8, 0x991772030e567104
fmv.d.x f16, x8
li x8, 0x8a17c6abe87e0a0f
fmv.d.x f17, x8
li x8, 0x692cf4c1a1f9131d
fmv.d.x f18, x8
li x8, 0x1aba9cc63749b4f6
fmv.d.x f19, x8
li x8, 0xaa7ae36b7bb9a52b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x77ccc8061defc1f8
sd x10, 0(x9)
li x10, 0x6f8a7847e7289ed3
sd x10, 8(x9)
li x10, 0xc837bef5d52a01d1
sd x10, 16(x9)
li x10, 0x5080a0a3c8572350
sd x10, 24(x9)
li x10, 0xdbe84d10f4cfc8fb
sd x10, 32(x9)
li x10, 0x8dc08780c146bbaf
sd x10, 40(x9)
li x10, 0xee69e493e496a6cf
sd x10, 48(x9)
li x10, 0x57fc51caf9554c8c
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
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 13(x12)
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x9)
remuw x14, x13, x17
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 15(x12)
csrrs x20, fflags, x0
addiw x16, x16, 1026
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x13
c.li x18, -23
c.li x17, 16
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x16, x16, x13
fsqrt.d f14, f14, dyn
csrrs x17, fflags, x0
mulhu x15, x19, x17
div x17, x13, x17
li x13, -4823608855342098605
csrrw x18, dscratch1, x13
li x16, -5079489837118353665
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x20, mtval2, x16
xor x17, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x20, f14, f19
csrrs x13, fflags, x0
fmv.x.w x14, f14
csrrs x14, fflags, x0
slti x13, x17, -1929
li x15, 1 # SDModel boundary_value: integer boundary operand
xor x13, x15, x20
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 16(x8)
csrrs x13, fflags, x0
c.and x15, x15
fcvt.s.d f20, f15, rdn
csrrs x18, fflags, x0
remuw x18, x20, x18
fmax.d f16, f18, f13
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
add x13, x17, x15
fle.s x19, f16, f14
csrrs x15, fflags, x0
lui x14, 978944
fence.i
c.xor x14, x14
fmaxm.d f19, f18, f18
csrrs x18, fflags, x0
fence.i
fence.i
fadd.d f20, f17, f20, rne
csrrs x13, fflags, x0
csrrsi x16, frm, 26
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f19, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.x.w x19, f19
csrrs x16, fflags, x0
li x9, 2415919064
c.ld x15, 16(x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x19, x17, -456
addiw x19, x13, 1960
c.slli x17, 29
fmv.x.w x14, f13
csrrs x20, fflags, x0
slliw x16, x20, 0
fence.i
mulhsu x13, x14, x15
li x12, 2415919068
sh x14, 4(x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x15, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
div x18, x17, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x16
fmin.d f19, f20, f14
csrrs x15, fflags, x0
fcvt.d.w f17, x13
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x13, x16, x13
fence.i
fnmsub.d f20, f16, f16, f13, rne
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, -1936
fcvt.d.w f15, x18
csrrs x13, fflags, x0
li x11, 2415919047
c.sd x14, 8(x11)
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 11(x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x19, x14, x13
fclass.d x19, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -2147586217216423052 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f14, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x20, f16, f17
csrrs x17, fflags, x0
fcvt.l.s x16, f16, rtz
csrrs x16, fflags, x0
fence.i
c.nop
csrrwi x19, dscratch0, 2
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 12(x11)
fmaxm.s f18, f17, f17
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x18, dyn
csrrs x15, fflags, x0
fmadd.d f20, f15, f18, f20, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.s f16, f18, dyn
csrrs x13, fflags, x0
fminm.s f14, f16, f18
csrrs x14, fflags, x0
fsgnjn.s f15, f13, f13
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
fround.d f14, f18, dyn
csrrs x14, fflags, x0
div x17, x16, x14
fence.i
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x19, x18
remuw x18, x15, x16
c.mv x15, x20
feq.d x20, f15, f14
csrrs x18, fflags, x0
fsgnjx.s f17, f13, f13
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.slli x17, 55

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