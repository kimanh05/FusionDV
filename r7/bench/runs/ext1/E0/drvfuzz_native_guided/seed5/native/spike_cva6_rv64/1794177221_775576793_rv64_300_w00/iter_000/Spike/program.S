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
li x13, 0xd295aee68293ceab
li x14, 0x327598eefcb49364
li x15, 0xf367365565b58cab
li x16, 0xeb6efad8a7accbaa
li x17, 0xba45f139ea353cee
li x18, 0x6b45e79f2896e4a7
li x19, 0x4a5deff547867256
li x20, 0x150ae2cd594d849b
li x8, 0xc9a67bb495e57ecd
fmv.d.x f13, x8
li x8, 0x3a124f8257cdf5c3
fmv.d.x f14, x8
li x8, 0x489a5fcb0e7f0b0e
fmv.d.x f15, x8
li x8, 0x5f396f5b0f858d68
fmv.d.x f16, x8
li x8, 0xf91b99aec1a39173
fmv.d.x f17, x8
li x8, 0x7f2ce95a977ef722
fmv.d.x f18, x8
li x8, 0x37be3cd56c3a7ee5
fmv.d.x f19, x8
li x8, 0xcd786c80c2649311
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe1174e7137123837
sd x10, 0(x9)
li x10, 0xa818eedd4a1fed75
sd x10, 8(x9)
li x10, 0xd3f13e8627875bd2
sd x10, 16(x9)
li x10, 0xcf6cb4f7e3982625
sd x10, 24(x9)
li x10, 0x777ec72fa2bdbbb7
sd x10, 32(x9)
li x10, 0x1c15b118683fa336
sd x10, 40(x9)
li x10, 0xbde9aa50a9b2b3d9
sd x10, 48(x9)
li x10, 0xa47b3fba187350c4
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
fence.i
addw x20, x18, x17
fcvt.s.d f19, f19, rmm
csrrs x13, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 11(x11)
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x20, x18
fence i, iw
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence.i
mulhu x20, x17, x14
sraiw x19, x14, 7
li x12, 2415919050
lb x16, 16(x12)
fcvt.s.w f19, x17, rne
csrrs x17, fflags, x0
li x2, 2415919044
c.lwsp x20, 12(sp)
fli.d f17, 0x1.0p-4
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.sub x14, x14
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 14(x11)
fence.i
c.addiw x13, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
divuw x13, x16, x15
c.subw x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 12(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhsu x17, x18, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 1
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x12)
fsqrt.d f19, f18, dyn
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 0(sp)
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 11(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x16
csrrs x16, fflags, x0
feq.s x13, f14, f18
csrrs x16, fflags, x0
li x12, 2415919065
fsw f17, 1(x12)
csrrs x13, fflags, x0
fmul.d f19, f19, f17, rtz
csrrs x20, fflags, x0
fmsub.d f18, f14, f19, f16, rup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, dyn
csrrs x20, fflags, x0
remw x18, x15, x14
fminm.d f18, f17, f20
csrrs x19, fflags, x0
mul x19, x13, x13
fence.i
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x16, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x20, dcsr, 3
li x20, -4941459834313758633
csrrc x14, mtval, x20
fsgnjn.s f14, f19, f14
csrrs x18, fflags, x0
fcvt.d.l f16, x20, rmm
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919040
lbu x17, 3(x11)
slliw x19, x19, 17
sraiw x19, x13, 11
fminm.d f18, f19, f13
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x19, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 370924358 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2151435418 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f14, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f20, f18, f13, dyn
csrrs x16, fflags, x0
fence.i
csrrsi x16, time, 6
fence.i
fsgnjx.d f19, f13, f13
csrrs x15, fflags, x0
fmsub.d f16, f14, f16, f16, rdn
csrrs x20, fflags, x0
addi x16, x15, -1128
fminm.s f16, f13, f15
csrrs x15, fflags, x0
rem x17, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.mv x13, x19
li x8, 2415919068
c.sw x13, 12(x8)
fmin.s f15, f15, f16
csrrs x19, fflags, x0
fence.i
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x19, dyn
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x16, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x14, x16, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x17, x20
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 3(x10)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
rem x15, x17, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f20, f18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x17, frm, 15
fli.d f16, 0.375
csrrs x13, fflags, x0
fadd.d f17, f13, f14, dyn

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