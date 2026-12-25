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
li x13, 0x8012ac450d24535c
li x14, 0x24b724ee223a9983
li x15, 0x2c440fcfda92f123
li x16, 0x88ec7108079b57f4
li x17, 0x7881a91733d98ec6
li x18, 0xc8fca748f7aea9e0
li x19, 0xd460d96ec32bdce1
li x20, 0x14367acdfe285fac
li x8, 0x39945bbb8fda5b57
fmv.d.x f13, x8
li x8, 0xd018f8bceccd2f38
fmv.d.x f14, x8
li x8, 0x9fb831c32ce14af5
fmv.d.x f15, x8
li x8, 0x20fb06fbf1fb465f
fmv.d.x f16, x8
li x8, 0x80705d90e0393850
fmv.d.x f17, x8
li x8, 0xfeda3cf771e60c08
fmv.d.x f18, x8
li x8, 0xf07866cda656817f
fmv.d.x f19, x8
li x8, 0xe7be82bf415a6e64
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8565ba0735e3208d
sd x10, 0(x9)
li x10, 0x9ed122cc17cae96b
sd x10, 8(x9)
li x10, 0xe3dd5d359e311a00
sd x10, 16(x9)
li x10, 0x17ba6f8cad591d23
sd x10, 24(x9)
li x10, 0x55ba36fc7d78c177
sd x10, 32(x9)
li x10, 0xe944be7e8395765e
sd x10, 40(x9)
li x10, 0x439209a7ee53c7c8
sd x10, 48(x9)
li x10, 0x27805a6fb0e6c727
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
mulw x20, x17, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x16, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x15, x14
fltq.s x16, f17, f13
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x14, x17
fcvt.wu.d x17, f19, rne
csrrs x20, fflags, x0
fence r, ior
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x17
csrrs x17, fflags, x0
li x9, 2415919036
sd x16, 1(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 39
li x13, -1 # SDModel boundary_value: integer boundary operand
addi x20, x13, 1716
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 5(x12)
csrrci x15, mscratch, 10
fmv.x.d x13, f14
csrrs x14, fflags, x0
addw x14, x17, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x19, 27
c.li x20, 25
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.d x13, f13, f13
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x14, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addiw x19, -11
fmul.d f18, f20, f20, dyn
csrrs x18, fflags, x0
sra x19, x13, x19
srl x16, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919051
fsw f13, 6(x11)
csrrs x18, fflags, x0
fence.i
rem x18, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fli.s f20, 0x1.0p-4
csrrs x13, fflags, x0
froundnx.d f13, f20, rdn
csrrs x16, fflags, x0
fcvt.d.lu f18, x13, rup
csrrs x15, fflags, x0
flt.d x14, f13, f18
csrrs x14, fflags, x0
andi x17, x13, 1711
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f20, f15, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.andi x15, -27
c.lui x16, 0xffff6
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, dyn
csrrs x19, fflags, x0
c.add x13, x16
slli x18, x17, 48
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x19, x15, x15
fsub.d f13, f16, f18, rup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 56
fcvt.d.w f14, x16
csrrs x14, fflags, x0
fli.s f19, min
csrrs x18, fflags, x0
fcvt.d.lu f17, x19, dyn
csrrs x19, fflags, x0
c.andi x15, -12
li x11, 2415919045
c.sd x13, 16(x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x15, dyn
csrrs x18, fflags, x0
fsgnj.s f16, f19, f16
csrrs x15, fflags, x0
mulh x15, x15, x14
fence.i
fence.i
li x8, 2415919055
sw x19, 4(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
xor x18, x20, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 62
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 0(x12)
fmv.x.w x16, f19
csrrs x18, fflags, x0
li x2, 2415919039
c.swsp x14, 12(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
c.subw x13, x13
fsqrt.s f16, f16, dyn
csrrs x19, fflags, x0
divw x19, x14, x15
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fence.i
remu x15, x13, x16
fli.s f17, 0.4375
csrrs x19, fflags, x0
fence.i
fence.i
li x8, 2415919072
c.lw x14, 8(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 1(x8)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.s f13, f20, f16
csrrs x19, fflags, x0
fsgnjx.s f19, f18, f15
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 0(x12)
csrrs x20, fflags, x0
fence.i
fminm.s f14, f18, f14
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x20, x18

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