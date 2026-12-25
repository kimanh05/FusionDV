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
li x13, 0x46a530de6934c949
li x14, 0xe4968958780c50de
li x15, 0x13b376f9c463007a
li x16, 0x9efd9238c0221a8a
li x17, 0x98f93aca31f85e51
li x18, 0xf59598af968ec02e
li x19, 0xc72f354e326f2163
li x20, 0x2b079a156c22227c
li x8, 0x59c0e30511c476fc
fmv.d.x f13, x8
li x8, 0x927ca827d6731911
fmv.d.x f14, x8
li x8, 0x6ca24f18861c4158
fmv.d.x f15, x8
li x8, 0xaf08f89ab21c2b46
fmv.d.x f16, x8
li x8, 0x97ab72c472d1012e
fmv.d.x f17, x8
li x8, 0x4a1580ee39f36f7
fmv.d.x f18, x8
li x8, 0xc2cc1a7950acb9b1
fmv.d.x f19, x8
li x8, 0xd4f66c3a7c26fc96
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8b53e86f807143dc
sd x10, 0(x9)
li x10, 0x70a255eefb1746d4
sd x10, 8(x9)
li x10, 0xc8ee56257395a047
sd x10, 16(x9)
li x10, 0xc7fd91b8db5516e5
sd x10, 24(x9)
li x10, 0x8a575aaf7642a8ee
sd x10, 32(x9)
li x10, 0x17f3147e02dacab5
sd x10, 40(x9)
li x10, 0xc9c043837810a809
sd x10, 48(x9)
li x10, 0x3b8100aad63c7131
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fle.d x19, f18, f14
csrrs x17, fflags, x0
mulhsu x16, x20, x18
fence.i
fence.i
srlw x13, x14, x15
xori x20, x15, -391
fmax.s f17, f15, f14
csrrs x15, fflags, x0
fcvt.lu.s x16, f15, rdn
csrrs x16, fflags, x0
fence.i
li x2, 2415919050
c.lwsp x18, 0(sp)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 0(sp)
c.nop
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
fcvt.d.w f19, x20
csrrs x13, fflags, x0
fcvt.l.s x20, f19, rtz
csrrs x13, fflags, x0
froundnx.s f19, f15, rup
csrrs x17, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x19, x15
fmaxm.d f16, f20, f14
csrrs x18, fflags, x0
li x9, 2415919044
lw x15, 12(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x19
fmsub.s f13, f20, f20, f18, rdn
csrrs x15, fflags, x0
sraiw x13, x18, 2
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 7
fli.s f17, 0x1.0p-4
csrrs x17, fflags, x0
sraw x16, x14, x18
fence.i
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x13, x13
fmadd.d f17, f19, f18, f15, rtz
csrrs x19, fflags, x0
lui x13, 737280
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x13, rne
csrrs x19, fflags, x0
div x15, x16, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x13, x15
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fence.i
fsgnjn.s f15, f17, f16
csrrs x18, fflags, x0
c.slli x20, 51
li x11, 2415919069
c.lw x15, 16(x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x19, 13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
fmin.s f15, f16, f20
csrrs x19, fflags, x0
fmv.d.x f16, x13
csrrs x19, fflags, x0
fcvt.s.d f17, f16, rne
csrrs x16, fflags, x0
fence.i
fence.i
li x9, 2415919048
c.lw x15, 0(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f13, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
feq.d x14, f15, f19
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addw x14, x18, x17
li x19, 4571231885456063807
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x13, time, x19
li x2, 2415919059
c.ldsp x19, 8(sp)
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 2(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsqrt.s f17, f17, rdn
csrrs x19, fflags, x0
fleq.s x17, f19, f20
csrrs x14, fflags, x0
div x19, x20, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.s x20, f15
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addi16sp sp, 16
fltq.d x19, f16, f17
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x18, x17, x16
fltq.d x15, f20, f14
csrrs x17, fflags, x0
c.add x14, x14
fdiv.d f20, f13, f15, rup
csrrs x13, fflags, x0
mulh x19, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f14, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x13, x18, -1344
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x13
li x9, 2415919033
c.lw x14, 4(x9)
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 11(x8)
csrrs x17, fflags, x0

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