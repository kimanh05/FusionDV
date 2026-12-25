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
li x13, 0x82420579f6c39e51
li x14, 0x3fa488533fc317d0
li x15, 0xe5e32972f24e5369
li x16, 0xdb97b757fccda69a
li x17, 0x3223e45fa8c81c91
li x18, 0x602b27685e4ed44f
li x19, 0xfc1547bf99d49e99
li x20, 0x417b79eceea3447a
li x8, 0xfd06e749cfa6099b
fmv.d.x f13, x8
li x8, 0x4b3deafc5c967b74
fmv.d.x f14, x8
li x8, 0x5a72dba3f959f7f6
fmv.d.x f15, x8
li x8, 0x696aaf3593ca921a
fmv.d.x f16, x8
li x8, 0xfebedd2b398d317c
fmv.d.x f17, x8
li x8, 0xdcf7d03432decdad
fmv.d.x f18, x8
li x8, 0x95ee54524770a054
fmv.d.x f19, x8
li x8, 0x87353c090fc59c9a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa8b342428bb1eb80
sd x10, 0(x9)
li x10, 0xcffaa22a8e1e315e
sd x10, 8(x9)
li x10, 0x2a43f3893d9b034b
sd x10, 16(x9)
li x10, 0xa177d6646007b77a
sd x10, 24(x9)
li x10, 0x54cab34339253873
sd x10, 32(x9)
li x10, 0x8535b065bf98bd44
sd x10, 40(x9)
li x10, 0x6bcb8449d3ce5807
sd x10, 48(x9)
li x10, 0x457a412ad66c44cd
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f17, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x20, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.d x16, f17, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x14, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
feq.s x13, f13, f14
csrrs x17, fflags, x0
mulw x13, x20, x19
fence.i
fence.i
mulh x14, x13, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f19, f16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.lu f18, x19, rmm
csrrs x13, fflags, x0
fli.d f15, 32768.0
csrrs x19, fflags, x0
fnmsub.s f14, f16, f17, f17, rne
csrrs x18, fflags, x0
mulh x13, x16, x16
fleq.d x13, f15, f18
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
andi x14, x14, -1606
fleq.d x18, f13, f20
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x13, x16, x14
fcvt.l.d x17, f20, rdn
csrrs x15, fflags, x0
fsub.d f18, f20, f15, rmm
csrrs x14, fflags, x0
fmadd.s f17, f14, f19, f19, rtz
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x15
li x9, 2415919055
flw f16, 14(x9)
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 12(x10)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x14, x13
li x15, 1124113116
csrrs x14, dcsr, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.s f17, f20, rup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x2, 2415919054
c.ldsp x16, 8(sp)
c.add x18, x20
mul x15, x16, x14
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x19, x17, x16
fadd.d f18, f15, f16, rup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x17, -32
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f18, f13, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f14, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.s f13, f14, rtz
csrrs x20, fflags, x0
feq.s x16, f18, f13
csrrs x19, fflags, x0
fence.i
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 2(x9)
csrrs x13, fflags, x0
mulhu x13, x17, x17
ori x19, x13, 1773
li x9, 2415919033
sb x16, 0(x9)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f16, 0.25
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 12
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x17, x14, x20
fltq.s x18, f17, f16
csrrs x18, fflags, x0
c.or x13, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x16, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addiw x13, -13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
addw x20, x15, x15
fsgnjn.s f15, f15, f16
csrrs x14, fflags, x0
li x2, 2415919065
c.lwsp x20, 8(sp)
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 32
c.subw x15, x14
fsqrt.d f17, f20, rmm
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.slli x15, 29
addi x16, x14, 1948
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrci x18, time, 28
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x19, x16, 8
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
fcvt.d.l f20, x13, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slt x13, x17, x17
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 15(x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addi x15, -14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
remuw x15, x15, x15
fcvt.s.l f17, x20, dyn
csrrs x20, fflags, x0
fmaxm.d f16, f18, f20
csrrs x14, fflags, x0
fence.i
fence w, ior
li x20, -797999747294753486
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x17, cycle, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 57
fcvt.d.lu f16, x19, rmm
csrrs x19, fflags, x0
li x15, -7519236328507789263
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrs x20, dscratch1, x15
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x8)
c.srli x15, 41
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x18, x17
fcvt.s.lu f19, x14, dyn
csrrs x17, fflags, x0
fence.i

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