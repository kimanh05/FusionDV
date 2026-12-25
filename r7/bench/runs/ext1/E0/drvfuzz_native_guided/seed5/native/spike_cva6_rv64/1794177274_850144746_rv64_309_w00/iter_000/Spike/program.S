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
li x13, 0x564c4f0c88907449
li x14, 0x5b24685ef8056ec5
li x15, 0x988f47ebab6b796c
li x16, 0x55e44f7bd339a1fe
li x17, 0xb1ecadd157a54ad2
li x18, 0xc3b8245dc86ed50d
li x19, 0xa857506c044f319c
li x20, 0x48781ab26bd04cdb
li x8, 0x6763d5471795fc91
fmv.d.x f13, x8
li x8, 0x5b917f9bfa917d78
fmv.d.x f14, x8
li x8, 0xdce4ff3e688aa021
fmv.d.x f15, x8
li x8, 0xcb8861e32178076a
fmv.d.x f16, x8
li x8, 0xccc9dd5a1b21bba6
fmv.d.x f17, x8
li x8, 0xaaf08b62604631bd
fmv.d.x f18, x8
li x8, 0x8dc33c5e3543c18b
fmv.d.x f19, x8
li x8, 0x7e73097d15e4bbbb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x221417d7c8ba892f
sd x10, 0(x9)
li x10, 0x9138e6d21c6dc93b
sd x10, 8(x9)
li x10, 0xb3a616628193df5b
sd x10, 16(x9)
li x10, 0x33a951819950f847
sd x10, 24(x9)
li x10, 0x3ea8880a5ea73512
sd x10, 32(x9)
li x10, 0xae7726c900031f5c
sd x10, 40(x9)
li x10, 0x709318433f928ee7
sd x10, 48(x9)
li x10, 0x42feaf3b27eb5edd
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
fnmsub.d f14, f16, f15, f14, rne
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 12(x12)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 4(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x18
sltiu x18, x19, 927
li x2, 2415919052
c.swsp x18, 8(sp)
fmadd.s f20, f15, f13, f16, rtz
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.wu.s x14, f20, dyn
csrrs x15, fflags, x0
li x2, 2415919067
c.swsp x16, 0(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, rmm
csrrs x15, fflags, x0
mulhu x13, x14, x15
c.srai x14, 1
li x18, 0 # SDModel boundary_value: integer boundary operand
sll x19, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2169201955 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2058952774 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f17, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x19, x13
divuw x17, x14, x13
c.andi x13, 3
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x14, dyn
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x19, x18, 58
csrrci x18, cycle, 9
fence.i
addiw x20, x14, 18
fsgnjn.s f14, f13, f13
csrrs x16, fflags, x0
fli.s f19, 2.5
csrrs x19, fflags, x0
fdiv.s f13, f14, f16, rne
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x19, x18, 2
c.ebreak
li x2, 2415919066
c.sdsp x18, 16(sp)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x13, x17, 29
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x16, x15, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x14, x13, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2798661507 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f16, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1303600337037995430 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4654308089139930961 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f18, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.d f14, f15, f20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.s f19, f17, f16, f13, dyn
csrrs x16, fflags, x0
fmadd.s f13, f16, f15, f20, rup
csrrs x17, fflags, x0
andi x14, x17, 463
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 4(x9)
remuw x15, x14, x17
fcvt.wu.s x20, f20, rup
csrrs x17, fflags, x0
fence.i
li x2, 2415919052
c.lwsp x18, 16(sp)
remw x15, x14, x13
c.addw x13, x14
fmul.d f15, f14, f15, dyn
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addiw x18, -19
li x12, 2415919052
sd x15, 16(x12)
fmv.x.w x19, f18
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x14, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x16, rup
csrrs x18, fflags, x0
remu x13, x19, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x17, x17
sltiu x14, x20, 1881
sraw x14, x15, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x13
c.li x14, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.sub x15, x14
c.addi x14, -30
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x9)
mulhu x18, x13, x20
fadd.d f15, f19, f19, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
fadd.s f18, f17, f19, dyn
csrrs x20, fflags, x0
li x18, 4621175309762188619
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x16, instret, x18
fcvt.d.l f17, x20, dyn
csrrs x15, fflags, x0
fence.i
fence.i
rem x17, x13, x17
fence.i
li x2, 2415919072
c.lwsp x16, 4(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x15, x17, x13
csrrwi x16, fcsr, 27
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f13, f14, f16
csrrs x13, fflags, x0
divuw x19, x13, x13
fsub.d f13, f14, f16, rne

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