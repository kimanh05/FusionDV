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
li x13, 0xab9233b854d6583f
li x14, 0xfc7b5067a56902f2
li x15, 0x2463b965c54d8280
li x16, 0x38ff182f62b73b44
li x17, 0xa48ecebf4b39b639
li x18, 0x7b4c0c42451cd26f
li x19, 0xe81fba566d1a1bd0
li x20, 0x645af6da301f43f7
li x8, 0xf77f0e01f2eff4c5
fmv.d.x f13, x8
li x8, 0x95c410da2bbe327f
fmv.d.x f14, x8
li x8, 0xf58cb11efca39be6
fmv.d.x f15, x8
li x8, 0xac4443ac9c5aa792
fmv.d.x f16, x8
li x8, 0xd70e00eb5061e43
fmv.d.x f17, x8
li x8, 0xa96597bcf9c13bc9
fmv.d.x f18, x8
li x8, 0xe6b6ac9a4bdb383b
fmv.d.x f19, x8
li x8, 0x303ae3456965f897
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5b28e023c69784ec
sd x10, 0(x9)
li x10, 0x367ff01870ca3e6
sd x10, 8(x9)
li x10, 0xcef351347174b1f5
sd x10, 16(x9)
li x10, 0xc233ce0c0b0df6a1
sd x10, 24(x9)
li x10, 0xd3ba59b9e07d741a
sd x10, 32(x9)
li x10, 0x74f6eafc4d870b49
sd x10, 40(x9)
li x10, 0x65cf84c8dc009048
sd x10, 48(x9)
li x10, 0xd0be4125c5108804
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
c.lui x16, 0xfffe2
fence.i
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 1(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f18, f15, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 2(x9)
slti x15, x14, 1279
fdiv.s f19, f18, f16, dyn
csrrs x18, fflags, x0
fround.d f15, f14, dyn
csrrs x16, fflags, x0
li x8, 2415919046
lwu x13, 12(x8)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f14, f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f15, x20, rtz
csrrs x15, fflags, x0
fsqrt.s f17, f14, dyn
csrrs x18, fflags, x0
fsgnj.d f14, f20, f14
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x17, x13, x13
fmsub.s f17, f13, f13, f19, dyn
csrrs x13, fflags, x0
fdiv.s f18, f19, f15, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.s f17, f13, f17
csrrs x15, fflags, x0
c.addiw x15, 9
fence.i
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 12(x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
div x19, x15, x20
fround.s f17, f17, dyn
csrrs x15, fflags, x0
addw x13, x17, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f19, f15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.w x18, f18
csrrs x19, fflags, x0
fcvt.w.s x15, f15, dyn
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srai x19, x17, 22
fleq.s x13, f14, f13
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f18, f16, f13
csrrs x19, fflags, x0
c.xor x14, x13
fmin.s f18, f15, f17
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -7927334902637990040 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4655951285103136932 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
srai x15, x20, 15
srai x20, x15, 24
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x13
c.andi x13, 20
sltu x13, x17, x16
fdiv.d f18, f17, f17, dyn
csrrs x17, fflags, x0
li x9, 2415919038
fsd f16, 15(x9)
csrrs x17, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.lu.d x13, f14, rmm
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x13, fflags, x0
remu x19, x14, x13
fence.i
c.add x14, x20
csrrsi x19, instret, 28
fmaxm.s f19, f13, f16
csrrs x18, fflags, x0
mulw x13, x18, x16
srli x19, x17, 40
fnmadd.d f18, f15, f13, f16, rne
csrrs x19, fflags, x0
fleq.d x20, f17, f19
csrrs x19, fflags, x0
fence.i
c.and x13, x15
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x14, x18, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x16, -16
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x17, x20
sltu x14, x20, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x18, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fence.i
mulhsu x13, x17, x19
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x17
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x17, x20
fence.i
divuw x17, x18, x15
fcvt.s.w f17, x18, rmm
csrrs x13, fflags, x0
fcvt.l.d x16, f13, rup
csrrs x16, fflags, x0
fcvt.w.d x20, f18, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.d f19, f15, dyn
csrrs x14, fflags, x0
mulw x19, x16, x19
c.add x14, x17
li x2, 2415919054
c.lwsp x18, 4(sp)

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