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
li x13, 0xaef5f1c1d051b970
li x14, 0x1e7fdc47c3e40ed6
li x15, 0x1eb03d5f689e9c6f
li x16, 0xc9aeb0c779505887
li x17, 0x6af9520fab286a7d
li x18, 0x78f6fff61ce5b8ea
li x19, 0x751f00bf7858e717
li x20, 0xe6bc51f483e68582
li x8, 0x2848a4915f4e46ce
fmv.d.x f13, x8
li x8, 0x81b1827a39720246
fmv.d.x f14, x8
li x8, 0xb58e396d3e73914d
fmv.d.x f15, x8
li x8, 0xcc7fa560979948c0
fmv.d.x f16, x8
li x8, 0x4a637d87b4797e5b
fmv.d.x f17, x8
li x8, 0x2da7b5c06c7eaeb
fmv.d.x f18, x8
li x8, 0x3a1e0fd29e77dd2a
fmv.d.x f19, x8
li x8, 0xc0a9afe02d3d493
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3d8b77a66adf2793
sd x10, 0(x9)
li x10, 0x3a98d7392f5817a
sd x10, 8(x9)
li x10, 0x87233ed51e04c16c
sd x10, 16(x9)
li x10, 0xea19b328ca359e30
sd x10, 24(x9)
li x10, 0x5c44be1cfeb8770c
sd x10, 32(x9)
li x10, 0xaf6e9673568aff7e
sd x10, 40(x9)
li x10, 0x85afddb2785b462d
sd x10, 48(x9)
li x10, 0xc07b32e5a32c1919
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
remuw x15, x16, x15
froundnx.s f18, f16, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x17, x18, x20
fence.i
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x14, x18
li x2, 2415919041
c.swsp x20, 8(sp)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 37
fcvt.w.s x20, f16, dyn
csrrs x16, fflags, x0
fence w, ow
mulw x13, x17, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f13, f17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x17, x16
c.nop
fence.i
c.andi x15, -28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.or x14, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 15
fadd.s f16, f19, f14, dyn
csrrs x18, fflags, x0
fence.i
rem x20, x14, x18
fadd.s f17, f16, f20, rne
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x17, x14, x13
mulw x18, x18, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x14, x16, 3
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x15
csrrs x13, fflags, x0
sllw x13, x17, x17
fcvt.s.d f20, f13, rtz
csrrs x18, fflags, x0
remu x17, x18, x14
c.lui x19, 0xffff6
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x18, x16
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f14, f13, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x17, f17, f18
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919051
sw x13, 3(x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x15, x16
fsub.d f18, f14, f16, dyn
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x20, x16
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, -32
fmul.s f15, f15, f17, rdn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
remu x20, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 8(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1091217143 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2460609495 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sllw x18, x20, x20
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 13(x11)
fli.s f18, -1.0
csrrs x17, fflags, x0
ori x16, x13, -867
csrrwi x17, cycle, 13
csrrwi x16, dscratch1, 29
fmul.d f20, f16, f13, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1073977104
csrrw x13, dcsr, x16
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x17, x16, x16
c.and x14, x15
fcvt.lu.s x20, f14, rtz
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrci x13, mcause, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x14, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x20, fflags, x0
li x12, 2415919069
lbu x20, 13(x12)
fleq.s x14, f15, f13
csrrs x14, fflags, x0
fence.i
fleq.s x20, f13, f16
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sll x16, x17, x15
fclass.s x19, f18
csrrs x15, fflags, x0
fround.s f17, f19, dyn
csrrs x19, fflags, x0
li x2, 2415919064
c.swsp x20, 0(sp)
fmsub.s f13, f20, f17, f17, rdn
csrrs x14, fflags, x0
fmul.s f17, f13, f13, rdn
csrrs x18, fflags, x0
fsgnjn.d f13, f14, f14
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 46
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x19, -1093
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x13, x15, x19
fsgnjn.d f20, f16, f19
csrrs x19, fflags, x0
fcvt.lu.s x19, f18, rmm
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup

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