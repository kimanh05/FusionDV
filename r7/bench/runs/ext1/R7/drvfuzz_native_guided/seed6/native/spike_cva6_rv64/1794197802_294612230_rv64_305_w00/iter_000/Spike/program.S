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
li x13, 0x42df59661a35449f
li x14, 0x623c5422e0787c6e
li x15, 0xb2fdd5825f53732b
li x16, 0xa28f77b611dfd30c
li x17, 0x48f6c2fc3947e88e
li x18, 0x7ce3c62eed94a239
li x19, 0x32bb311181784e71
li x20, 0x5321a2837006e7d2
li x8, 0x460d78bf88b3f46c
fmv.d.x f13, x8
li x8, 0x2a21a193b9f00e69
fmv.d.x f14, x8
li x8, 0xbba7a7ed3ba59bab
fmv.d.x f15, x8
li x8, 0xe00c71c2008fc359
fmv.d.x f16, x8
li x8, 0xeadd970e86dfeeff
fmv.d.x f17, x8
li x8, 0x37511fa747141dcb
fmv.d.x f18, x8
li x8, 0x439b64406d60ff45
fmv.d.x f19, x8
li x8, 0x6f107de6a660c8d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x20337447ae3ec99a
sd x10, 0(x9)
li x10, 0x2ed74387a12c7cf7
sd x10, 8(x9)
li x10, 0xf4c30b5b668d1e6a
sd x10, 16(x9)
li x10, 0xc6cf578f9b100f54
sd x10, 24(x9)
li x10, 0x9c02b3f32716038c
sd x10, 32(x9)
li x10, 0x7bc70979a0d8ac32
sd x10, 40(x9)
li x10, 0x4bcf796b58a63482
sd x10, 48(x9)
li x10, 0xed6a0d35778951f2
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
li x12, 2415919037
flw f19, 7(x12)
csrrs x14, fflags, x0
li x9, 2415919032
sw x13, 5(x9)
fcvt.wu.s x19, f14, rmm
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhsu x20, x20, x20
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f13, f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.d x14, f16, rne
csrrs x14, fflags, x0
or x20, x17, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 4
fltq.s x18, f16, f17
csrrs x17, fflags, x0
fence.i
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x19, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x16, x15, 14
fmsub.s f13, f14, f19, f14, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvtmod.w.d x13, f18, rtz
csrrs x17, fflags, x0
li x9, 2415919042
lb x19, 13(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f16, f15, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 15
fmaxm.s f18, f20, f14
csrrs x18, fflags, x0
fence.i
fltq.d x14, f17, f20
csrrs x20, fflags, x0
fsgnjx.s f14, f20, f16
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.l f15, x16, dyn
csrrs x17, fflags, x0
fcvt.wu.d x18, f14, dyn
csrrs x15, fflags, x0
fsgnj.s f19, f17, f19
csrrs x20, fflags, x0
fcvt.s.d f13, f17, rdn
csrrs x17, fflags, x0
srli x16, x15, 11
fmax.s f20, f18, f15
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x13, dyn
csrrs x18, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 10(x9)
fcvt.d.lu f16, x16, rdn
csrrs x14, fflags, x0
feq.s x18, f14, f18
csrrs x16, fflags, x0
subw x14, x18, x20
fminm.s f18, f13, f13
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x15, x15, 2004
li x11, 2415919038
c.sd x15, 0(x11)
c.nop
froundnx.d f15, f16, rtz
csrrs x16, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x16, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
slli x18, x13, 39
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f14, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.s f17, f16, f17
csrrs x15, fflags, x0
remuw x17, x17, x16
li x11, 2415919064
fld f20, 8(x11)
csrrs x15, fflags, x0
fence.i
divw x17, x18, x20
fli.s f20, 0.375
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
remw x18, x18, x16
remuw x15, x19, x18
fence.i
divw x18, x13, x14
divu x15, x15, x20
c.xor x13, x14
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.s x15, f15
csrrs x17, fflags, x0
fence.i
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x19, x14, x19
fle.d x18, f20, f14
csrrs x18, fflags, x0
fltq.d x14, f14, f13
csrrs x17, fflags, x0
fence.i
mulhsu x17, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.and x13, x15
fclass.d x15, f13
csrrs x18, fflags, x0
c.addi16sp sp, 16
fcvt.wu.s x14, f15, rne
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sltiu x17, x13, -1161
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
c.slli x20, 51
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 3(x9)
c.srli x13, 48
fsgnjx.s f14, f15, f19
csrrs x19, fflags, x0
fltq.s x18, f15, f15
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f15, f18, f15, rup # Post data-sensitive cleanup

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