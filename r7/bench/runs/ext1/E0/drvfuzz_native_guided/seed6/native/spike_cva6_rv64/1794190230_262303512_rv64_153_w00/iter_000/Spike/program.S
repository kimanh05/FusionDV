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
li x13, 0xaaac6457ac3d161f
li x14, 0x16b33c1061cce28f
li x15, 0x5fecb14f1e02ed34
li x16, 0xae51ab3216bfea29
li x17, 0x1a9559b45c22124f
li x18, 0xce15269b534207cb
li x19, 0x9564844a6d62025
li x20, 0x77f7fc8d4b0dc3b5
li x8, 0x1e8a8cd169a05976
fmv.d.x f13, x8
li x8, 0x5c696c9c1b29d9b4
fmv.d.x f14, x8
li x8, 0xfd3fc870cce02b4f
fmv.d.x f15, x8
li x8, 0x4e5f72fb25ef07d4
fmv.d.x f16, x8
li x8, 0x1e446511ea82229d
fmv.d.x f17, x8
li x8, 0x684b995f960b7be2
fmv.d.x f18, x8
li x8, 0xfb9cb84c8de102a7
fmv.d.x f19, x8
li x8, 0x8d3d0547a599df61
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3c764a1b1f89c7d1
sd x10, 0(x9)
li x10, 0xd77816d97e821bec
sd x10, 8(x9)
li x10, 0x48459ed8c3d94467
sd x10, 16(x9)
li x10, 0x496f9b0fcb5b03f1
sd x10, 24(x9)
li x10, 0x507ecdfd71be7396
sd x10, 32(x9)
li x10, 0x2fa54dc91b0832f4
sd x10, 40(x9)
li x10, 0x58ad469234996d99
sd x10, 48(x9)
li x10, 0x27a4720c8fac9cd7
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
li x12, 2415919039
c.lw x15, 8(x12)
fsub.d f15, f14, f19, rtz
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.d x15, f14, f19
csrrs x16, fflags, x0
c.addi16sp sp, 16
li x19, 0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x17, mcause, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x14
fence.i
fmaxm.s f20, f16, f14
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x15, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x18, x19, 786
c.srli x14, 17
fence.i
fence.i
li x9, 2415919035
ld x20, 3(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sra x13, x15, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x20
fli.s f17, 0.25
csrrs x13, fflags, x0
remu x17, x20, x14
and x14, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.d f14, f16, f16, f18, dyn
csrrs x18, fflags, x0
remu x13, x17, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -2411920471226993262 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -6163152737836993891 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f19, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.d f19, f16, f14
csrrs x19, fflags, x0
fmadd.d f13, f14, f14, f13, rup
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x17, x20
fsgnj.s f13, f15, f15
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3408352576 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3909943246 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x15, x14, x17
li x9, 2415919060
c.sw x15, 8(x9)
c.li x19, 15
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x19, f17, f14
csrrs x17, fflags, x0
c.addw x15, x15
feq.s x15, f15, f15
csrrs x19, fflags, x0
fclass.s x16, f15
csrrs x13, fflags, x0
c.addiw x18, -31
mul x16, x14, x14
fcvt.wu.s x17, f16, dyn
csrrs x20, fflags, x0
c.sub x15, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addi x13, 31
divw x18, x14, x15
mulw x20, x18, x17
mulw x13, x13, x14
div x14, x17, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x18, x20
srliw x16, x13, 26
fmaxm.s f20, f19, f18
csrrs x19, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 14(x8)
csrrs x15, fflags, x0
froundnx.d f17, f13, dyn
csrrs x19, fflags, x0
froundnx.s f19, f19, rdn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919066
flw f19, 10(x8)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x11)
fmax.d f15, f18, f18
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x16, f20, f14
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x19
csrrs x19, fflags, x0
c.li x20, 3
fnmsub.s f19, f18, f14, f16, rtz
csrrs x19, fflags, x0
fence.i
fence.i
c.lui x16, 0xffff9
fence o, i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
or x13, x15, x19
c.slli x13, 55
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.d f13, f17, f20
csrrs x16, fflags, x0
andi x20, x18, -1999
fminm.d f16, f15, f14
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sub x14, x16, x18
ori x17, x18, -47
fence.i
fli.d f19, 0.3125
csrrs x19, fflags, x0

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