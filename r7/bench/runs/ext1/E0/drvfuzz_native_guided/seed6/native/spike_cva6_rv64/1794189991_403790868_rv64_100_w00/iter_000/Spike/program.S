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
li x13, 0xcd0e6124d661c4ac
li x14, 0x2c372ad66ef45573
li x15, 0x87abf87c0f25a6e1
li x16, 0x5863578320ea87ac
li x17, 0xac15f87bc1397e08
li x18, 0x713c152cde546fc0
li x19, 0x38ebf12e76921e86
li x20, 0x103c8fc700352388
li x8, 0xe503909f7e79c47a
fmv.d.x f13, x8
li x8, 0x253c484416210aa6
fmv.d.x f14, x8
li x8, 0x67a6ae95c5249144
fmv.d.x f15, x8
li x8, 0x58758cee7c673892
fmv.d.x f16, x8
li x8, 0xda818ca004f35ad2
fmv.d.x f17, x8
li x8, 0x11b21cbfb4b6e2c
fmv.d.x f18, x8
li x8, 0x3cd42bc48b76b991
fmv.d.x f19, x8
li x8, 0xa66f643910af6296
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3d93c5a058d8b21a
sd x10, 0(x9)
li x10, 0xa5f2f074a1471715
sd x10, 8(x9)
li x10, 0xf0e36326ac17fe85
sd x10, 16(x9)
li x10, 0xadecc032d76a9def
sd x10, 24(x9)
li x10, 0xe1ad86887a0c11ec
sd x10, 32(x9)
li x10, 0xc727f9386dbb51b9
sd x10, 40(x9)
li x10, 0x3b7ab30a3e321fbd
sd x10, 48(x9)
li x10, 0xc2ce32076c217bd2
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
fle.d x18, f18, f16
csrrs x18, fflags, x0
fround.s f14, f13, rne
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f19, f16, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.d x18, f20
csrrs x18, fflags, x0
csrrci x18, fflags, 25
fround.s f14, f17, rdn
csrrs x19, fflags, x0
fsgnj.d f19, f19, f16
csrrs x16, fflags, x0
sll x14, x14, x19
fsub.d f18, f20, f19, dyn
csrrs x18, fflags, x0
fleq.d x18, f14, f18
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x15, x14
fence.i
fence.i
fminm.s f19, f17, f14
csrrs x20, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 4(x12)
fmaxm.d f15, f15, f17
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x18, fflags, x0
fence.i
fence.i
li x10, 2415919057
lwu x20, 12(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x16, dyn
csrrs x15, fflags, x0
li x2, 2415919055
c.swsp x15, 4(sp)
fminm.d f18, f16, f18
csrrs x18, fflags, x0
c.nop
li x2, 2415919047
c.swsp x18, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
flt.s x19, f13, f13
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f16, f19, f14
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
c.lui x14, 0xfffe8
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x11, 2415919046
lh x14, 16(x11)
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x9)
fence.i
mul x16, x13, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 14
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x13
remw x18, x20, x17
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, dyn
csrrs x15, fflags, x0
andi x16, x20, -168
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x17, x20, 1047
remu x13, x13, x14
fnmadd.d f16, f20, f18, f18, rne
csrrs x14, fflags, x0
fence.i
fmsub.d f15, f20, f20, f17, rup
csrrs x16, fflags, x0
fmadd.d f13, f19, f14, f18, dyn
csrrs x20, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 2(x12)
fle.s x16, f14, f18
csrrs x13, fflags, x0
lui x13, 868352
c.srli x13, 26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f16, f18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ori x18, x13, -1948
fcvt.lu.s x14, f18, rtz
csrrs x15, fflags, x0
fcvt.d.s f15, f17
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919041
lwu x15, 3(x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x16, x16
feq.s x19, f13, f14
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
and x15, x14, x16
li x9, 2415919046
c.lw x14, 16(x9)
fsqrt.s f17, f14, rne
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.d f18, f17, f18, rne
csrrs x18, fflags, x0
fnmsub.s f13, f18, f13, f19, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1401169873 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1039344962 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f15, f20, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x20, rup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srl x17, x14, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x18
fence.i
remu x14, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2223569286 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 939336094 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup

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