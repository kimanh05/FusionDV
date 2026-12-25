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
li x13, 0x207d21ea75a5017
li x14, 0x7dd78f257037f454
li x15, 0x8a1683c43bdc1572
li x16, 0xd15d20228c833f32
li x17, 0x5ea361ae0761bd86
li x18, 0x5596636a11419609
li x19, 0xa8c600a6a25c61cf
li x20, 0x5aa54b338d1e1af4
li x8, 0x2785dc358bfb100e
fmv.d.x f13, x8
li x8, 0x3db012d8f94fe971
fmv.d.x f14, x8
li x8, 0x1d0cae4075eaea7d
fmv.d.x f15, x8
li x8, 0x49628e51c0b541f4
fmv.d.x f16, x8
li x8, 0xe4bdeced3f988223
fmv.d.x f17, x8
li x8, 0x56330bd301c54868
fmv.d.x f18, x8
li x8, 0x31776f0ae8f4beff
fmv.d.x f19, x8
li x8, 0xc841e05e7ee3e15c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa884adaa3bd0d428
sd x10, 0(x9)
li x10, 0xe686124ee865e485
sd x10, 8(x9)
li x10, 0xb4abc4d9df178854
sd x10, 16(x9)
li x10, 0x18e7cf21aa4a4b37
sd x10, 24(x9)
li x10, 0x20141e1c1f4550bf
sd x10, 32(x9)
li x10, 0x48007aa52f6cca89
sd x10, 40(x9)
li x10, 0x7d004b09287374ab
sd x10, 48(x9)
li x10, 0xf05d39335e217156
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
xor x17, x13, x17
c.xor x15, x14
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x20, x16
c.srli x15, 12
fence.i
fence.i
fence.i
fcvt.l.s x17, f14, rne
csrrs x15, fflags, x0
remuw x15, x20, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 50
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 9(x8)
csrrs x18, fflags, x0
c.lui x13, 0xfffea
fence.i
fsgnjn.d f13, f20, f19
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
c.ebreak
fence.i
fmax.s f19, f20, f18
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remuw x18, x13, x16
feq.d x14, f20, f15
csrrs x18, fflags, x0
fadd.d f18, f13, f18, rtz
csrrs x18, fflags, x0
fcvt.d.s f16, f18
csrrs x16, fflags, x0
fence r, io
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x15, x16
fence.i
fmv.w.x f17, x16
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f14, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.s f17, f14, f17, f17, rmm
csrrs x14, fflags, x0
fcvt.d.wu f17, x17
csrrs x17, fflags, x0
fence.i
c.lui x13, 0x4
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 15(x9)
mulhu x20, x18, x15
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
srlw x13, x17, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
add x15, x15, x15
fcvt.d.wu f20, x16
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x13
c.xor x15, x15
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x15, x19
fleq.d x15, f16, f15
csrrs x17, fflags, x0
fleq.d x14, f13, f20
csrrs x13, fflags, x0
fmsub.s f16, f15, f14, f20, dyn
csrrs x15, fflags, x0
fsgnjx.s f20, f18, f19
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x14
fence.i
li x8, 2415919044
sw x15, 4(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2513402419 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f20, f13, f17
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 8(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x13, rup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x16, 0x2
sra x15, x18, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033
lwu x13, 8(x10)
c.sub x15, x14
fleq.s x17, f15, f19
csrrs x16, fflags, x0
slt x13, x16, x15
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x19, x13, x15
c.addiw x20, -22
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 16(x8)
fnmadd.d f18, f15, f14, f13, rup
csrrs x13, fflags, x0
flt.s x17, f17, f19
csrrs x19, fflags, x0
fence.i
li x2, 2415919036
c.lwsp x14, 12(sp)
mulhsu x15, x14, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f16, f17, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x16, x15, x16
li x11, 2415919068
c.sd x15, 16(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1491440430 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2164923985 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2459472959944895224 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x15, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x15, f19, f17
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x20, x20
fmax.s f20, f16, f18
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner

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