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
li x13, 0xb1da3485a02e3eb8
li x14, 0x59db9a7fb0a3a1be
li x15, 0x341ec22b9e83bb9c
li x16, 0xe68e318a92a19e8e
li x17, 0xf4a20324832a9a73
li x18, 0xb9c8dd705c93ffbe
li x19, 0xfd7ca2acbffe0e1c
li x20, 0x45620acdb0902e8b
li x8, 0xd9323d55219647d8
fmv.d.x f13, x8
li x8, 0xb1b9575b70eebe8c
fmv.d.x f14, x8
li x8, 0x1d23600af9cc8baf
fmv.d.x f15, x8
li x8, 0xcae7cf5d1d2e01c9
fmv.d.x f16, x8
li x8, 0xea8b3b57c96009fc
fmv.d.x f17, x8
li x8, 0x4aa04b16fc37fa25
fmv.d.x f18, x8
li x8, 0x5087c69d9a973f33
fmv.d.x f19, x8
li x8, 0xe350bee73f06914f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc255b2390f24fb6f
sd x10, 0(x9)
li x10, 0xf753f524839efc9d
sd x10, 8(x9)
li x10, 0xb128689e1138cf81
sd x10, 16(x9)
li x10, 0xbc6c614010f01e85
sd x10, 24(x9)
li x10, 0x77ac3d1d06159b92
sd x10, 32(x9)
li x10, 0x785890566415f40c
sd x10, 40(x9)
li x10, 0x20248fb23e434ced
sd x10, 48(x9)
li x10, 0x9ee710dd84621965
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x18, 7609378210668042576
csrrs x15, mtval, x18
slliw x20, x14, 22
fence.i
fnmsub.d f16, f17, f17, f14, rtz
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x19, -1380
divuw x19, x19, x18
fence.i
fsgnj.d f13, f19, f20
csrrs x18, fflags, x0
fence.i
fleq.s x13, f20, f17
csrrs x19, fflags, x0
addi x16, x16, -1412
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.s f17, f13, f15
csrrs x14, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
c.ebreak
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x17, x18, -1982
fltq.s x15, f15, f14
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x20, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x18, dyn
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x19, x20
fsgnjn.d f19, f15, f15
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x13, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x15, x16, 377
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x20
csrrsi x13, time, 19
flt.d x14, f20, f14
csrrs x14, fflags, x0
mulhsu x18, x18, x19
li x2, 2415919053
c.lwsp x19, 4(sp)
fmsub.d f15, f14, f20, f17, rne
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f17, f20, f16, dyn
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.srli x14, 20
slli x14, x15, 55
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x16, fflags, x0
li x9, 2415919061
c.sw x13, 0(x9)
fsgnj.d f20, f15, f13
csrrs x19, fflags, x0
fleq.d x16, f13, f16
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
xori x15, x19, -280
li x19, 1 # SDModel boundary_value: integer boundary operand
c.add x20, x19
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x10)
fmaxm.d f18, f18, f18
csrrs x17, fflags, x0
divu x19, x17, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.s x16, f14, f16
csrrs x14, fflags, x0
fsub.s f14, f20, f13, rdn
csrrs x20, fflags, x0
fmin.s f18, f18, f17
csrrs x18, fflags, x0
srl x13, x18, x15
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
feq.s x14, f17, f18
csrrs x18, fflags, x0
c.lui x18, 0x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x17, x20, -1647
fmin.s f18, f18, f15
csrrs x15, fflags, x0
slliw x14, x13, 27
li x8, 2415919038
lwu x15, 2(x8)
fmul.d f18, f14, f14, rne
csrrs x16, fflags, x0
fence.i
fcvt.d.lu f18, x17, rtz
csrrs x15, fflags, x0
li x9, 2415919052
c.sd x15, 8(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x14
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x19, x15, -563
fclass.d x16, f14
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x15, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x13
fcvt.d.lu f19, x17, rdn
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 14
fmsub.d f13, f18, f13, f17, rdn
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x16, x19
c.addw x15, x13
fround.s f17, f19, rup
csrrs x17, fflags, x0
c.subw x14, x15
fleq.s x15, f15, f16
csrrs x15, fflags, x0
c.srai x15, 17
sllw x19, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f17, f14, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 5(x8)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x15, x20
fence iw, or
fnmsub.d f18, f13, f15, f15, dyn
csrrs x15, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access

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