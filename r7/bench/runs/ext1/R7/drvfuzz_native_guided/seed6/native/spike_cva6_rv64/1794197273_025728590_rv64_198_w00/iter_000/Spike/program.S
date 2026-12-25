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
li x13, 0x224e2f4c63f4971e
li x14, 0x7cef67630fd38135
li x15, 0xef72a72ee5480044
li x16, 0xc4bc5bb3034faa10
li x17, 0x60e08d041ccc59a8
li x18, 0x1d5813f64282cb19
li x19, 0xbadefac358d709fe
li x20, 0x1e4784619b0ec6b6
li x8, 0x4dea138c144aa44f
fmv.d.x f13, x8
li x8, 0x3ec13b5c70332452
fmv.d.x f14, x8
li x8, 0xfee5ba920a2a0561
fmv.d.x f15, x8
li x8, 0xc0fd9b99cf0f7a6b
fmv.d.x f16, x8
li x8, 0x57839676897bab64
fmv.d.x f17, x8
li x8, 0x84b0c1827363fd44
fmv.d.x f18, x8
li x8, 0xaa31a2a2bc41fb40
fmv.d.x f19, x8
li x8, 0xa71e95e4050f340f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x44d8b1446b19909f
sd x10, 0(x9)
li x10, 0x50505b24a2674b5c
sd x10, 8(x9)
li x10, 0xd0cd0a01b764800e
sd x10, 16(x9)
li x10, 0xf3f6d39a7bbcc9df
sd x10, 24(x9)
li x10, 0x3787e826c91da335
sd x10, 32(x9)
li x10, 0xae803a181cccd05b
sd x10, 40(x9)
li x10, 0x532c48891bcc35ec
sd x10, 48(x9)
li x10, 0x1923631b8cbaa1f0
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
remw x15, x14, x14
fsgnj.d f20, f13, f14
csrrs x17, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 6(x9)
slti x15, x16, -207
fcvt.d.s f20, f14
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x18, x19, x15
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x15
remuw x14, x18, x18
fsqrt.s f20, f18, rmm
csrrs x14, fflags, x0
fclass.s x18, f18
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x20, x19, -902
fence.i
fmv.x.w x15, f14
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.addiw x16, -5
fminm.s f18, f17, f18
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addi x19, 28
li x8, 2415919046
lb x17, 4(x8)
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x10)
fmv.d.x f15, x20
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x17, x19, 41
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x13, -14
remuw x20, x13, x20
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x16, 1255276608101610775
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x17, time, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f20, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, rdn
csrrs x15, fflags, x0
srl x15, x15, x15
fcvt.d.wu f18, x14
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, rup
csrrs x19, fflags, x0
fmadd.d f20, f15, f15, f17, rne
csrrs x15, fflags, x0
divuw x20, x17, x19
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x17, x15
srl x17, x20, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x16
feq.s x15, f19, f20
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3314470757 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3100019607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f16, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.d f20, f14, f13, rdn
csrrs x18, fflags, x0
fmin.d f14, f17, f17
csrrs x16, fflags, x0
fcvt.lu.s x14, f18, rmm
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x14, x14
srai x17, x17, 52
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addw x15, x15
fdiv.d f14, f13, f15, rdn
csrrs x15, fflags, x0
fmadd.d f16, f17, f19, f20, rtz
csrrs x18, fflags, x0
remu x13, x14, x16
li x14, -3845454414304440741
csrrc x18, mtval, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
fence.i
li x8, 2415919058
fsd f19, 3(x8)
csrrs x15, fflags, x0
fsgnjn.d f17, f16, f19
csrrs x16, fflags, x0
c.addi16sp sp, 16
fmax.s f18, f18, f16
csrrs x19, fflags, x0
li x2, 2415919044
c.swsp x13, 8(sp)
csrrsi x18, dscratch1, 13
c.li x17, -24
divuw x19, x15, x20
fence.i
fmaxm.d f14, f13, f13
csrrs x18, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 5(x10)
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
subw x17, x13, x14
fcvt.d.lu f16, x16, rup
csrrs x13, fflags, x0
csrrci x14, instret, 25
fsqrt.s f15, f19, rup
csrrs x14, fflags, x0
fence.i
fsgnj.s f13, f13, f13
csrrs x17, fflags, x0
fnmadd.d f17, f19, f15, f20, rmm
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
and x18, x20, x16
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x15, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x10)
fltq.s x16, f14, f15
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3538855174226026325 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1036192364186617485 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f13, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x14, 0xd
fence.i
li x8, 2415919061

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