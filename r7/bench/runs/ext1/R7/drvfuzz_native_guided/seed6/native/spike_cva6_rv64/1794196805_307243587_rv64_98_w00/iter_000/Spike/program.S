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
li x13, 0x165e5c6b359fe9c6
li x14, 0x1d1323ff5710b985
li x15, 0xb40497f9d42a8a3a
li x16, 0x7e0c8b4011359298
li x17, 0xf0ff3c7f19f36189
li x18, 0xbcd1cbb0182c5421
li x19, 0xb8aef7899835aac4
li x20, 0xc1bc88803f1d20b
li x8, 0x5eb9cc5abf5c3e9
fmv.d.x f13, x8
li x8, 0x62f95bb555c6a80d
fmv.d.x f14, x8
li x8, 0xc85c426e11cab787
fmv.d.x f15, x8
li x8, 0xf1cb66f3328c2167
fmv.d.x f16, x8
li x8, 0x71a3a9a6e6b32970
fmv.d.x f17, x8
li x8, 0xf50e18b3abaccae3
fmv.d.x f18, x8
li x8, 0x591cc88966244ba1
fmv.d.x f19, x8
li x8, 0x8de3fbcc75b21a1d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x123b6300dc851f78
sd x10, 0(x9)
li x10, 0x77ba8018b92b2b2b
sd x10, 8(x9)
li x10, 0x3ac071345e90b7d3
sd x10, 16(x9)
li x10, 0x66e7c5e23d0c06e1
sd x10, 24(x9)
li x10, 0xa1c08050b717c1fc
sd x10, 32(x9)
li x10, 0xa9f4afd427fa260b
sd x10, 40(x9)
li x10, 0xf72a31953fbe6b66
sd x10, 48(x9)
li x10, 0x12a40cd291400fe2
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
or x18, x20, x14
li x8, 2415919070
sb x13, 2(x8)
c.nop
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 16(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, rne
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x15, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x17, x16
fsub.d f16, f13, f19, rtz
csrrs x13, fflags, x0
li x9, 2415919034
sh x19, 3(x9)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 8(x8)
csrrs x20, fflags, x0
fltq.s x18, f16, f14
csrrs x15, fflags, x0
fence.i
fmax.d f18, f20, f13
csrrs x20, fflags, x0
fminm.d f20, f19, f13
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x16, x20, x20
mulhsu x16, x14, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, dyn
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.s x19, f16, f17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.d x14, f16, rup
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addiw x18, 26
fleq.s x19, f14, f16
csrrs x16, fflags, x0
fence.i
fltq.d x18, f17, f13
csrrs x14, fflags, x0
fence.i
csrrci x16, dcsr, 5
fence.i
feq.s x17, f13, f20
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x19, x19
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x15, x16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x14, x17
fround.d f13, f15, dyn
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x13, x18
fltq.s x18, f19, f17
csrrs x20, fflags, x0
c.addw x14, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhu x16, x15, x14
li x16, 22
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x20, mcause, x16
c.nop
li x16, -1 # SDModel boundary_value: integer boundary operand
sub x13, x16, x17
csrrwi x16, mtval2, 2
li x10, 2415919060
c.sw x13, 4(x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x13, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 234895631860128804 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 244534387913780946 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.d f19, f18, f16, rup
csrrs x14, fflags, x0
li x2, 2415919057
c.sdsp x14, 16(sp)
fcvt.wu.s x20, f14, rne
csrrs x16, fflags, x0
li x14, 1975852286118572528
csrrw x14, dscratch1, x14
fleq.d x17, f14, f14
csrrs x15, fflags, x0
fmv.x.w x20, f15
csrrs x17, fflags, x0
c.or x14, x15
fdiv.d f16, f19, f19, dyn
csrrs x14, fflags, x0
li x8, 2415919063
lhu x16, 3(x8)
slt x20, x18, x19
div x19, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrwi x14, dcsr, 27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 14(x10)
fleq.s x19, f17, f14
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fsgnj.s f14, f15, f18
csrrs x13, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 10(x12)
c.lui x20, 0x1f
li x10, 2415919067
c.sw x15, 0(x10)
li x11, 2415919071
fsw f19, 3(x11)
csrrs x20, fflags, x0
flt.d x19, f17, f15
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
or x18, x17, x15
li x2, 2415919047
c.ldsp x14, 8(sp)
fence.i
c.srli x13, 58
fence.i
mulhu x19, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
addiw x19, x15, 812
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f19, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3619102122 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 906283211 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f17, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f19, f15, f18
csrrs x17, fflags, x0
li x10, 2415919045
lb x18, 7(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand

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