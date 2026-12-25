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
li x13, 0x594257b4fbde2596
li x14, 0x8d958ed24105131e
li x15, 0x73a4fe4b97ed0128
li x16, 0x9231ba5d7ffd30d7
li x17, 0xaefcc3873d9e085c
li x18, 0xbc2e14482d75a299
li x19, 0x9205ed8cf0c73da9
li x20, 0xfd488c965b3886dc
li x8, 0xe4c45a9a6e576921
fmv.d.x f13, x8
li x8, 0x7a7b60d181357a0d
fmv.d.x f14, x8
li x8, 0x649572c66fb9e86c
fmv.d.x f15, x8
li x8, 0xf484dd5b788fd5e8
fmv.d.x f16, x8
li x8, 0xd03df3b4b8efee19
fmv.d.x f17, x8
li x8, 0x8f0281d0dc217084
fmv.d.x f18, x8
li x8, 0xcfa67a5ef7a47dd
fmv.d.x f19, x8
li x8, 0x8732b52a73a77067
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3a27ff79505aacc0
sd x10, 0(x9)
li x10, 0x9f13c4df5d98672a
sd x10, 8(x9)
li x10, 0x53a77d7a758cfcab
sd x10, 16(x9)
li x10, 0xdd87fff48e8066d0
sd x10, 24(x9)
li x10, 0xa13850558b2c334f
sd x10, 32(x9)
li x10, 0x44369f038b04976c
sd x10, 40(x9)
li x10, 0xaab47c3b72a87515
sd x10, 48(x9)
li x10, 0x567a6ec76e061802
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
fsgnjn.s f15, f16, f15
csrrs x17, fflags, x0
c.li x18, 14
remw x19, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1246082310749345760 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919039
sh x13, 10(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 50
c.nop
divw x15, x17, x19
c.add x18, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x14, x13
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x19, x19, 6
fcvt.d.s f14, f16
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x13
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 14
li x9, 2415919051
sh x16, 13(x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
or x16, x18, x16
c.lui x20, 0xc
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 5
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x14, x20, x16
fence.i
fmsub.d f13, f18, f18, f19, dyn
csrrs x17, fflags, x0
li x8, 2415919051
sd x20, 6(x8)
fclass.s x20, f17
csrrs x20, fflags, x0
fsgnjx.s f19, f18, f20
csrrs x15, fflags, x0
fleq.s x18, f13, f16
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 6
mulhu x17, x20, x13
c.and x14, x15
li x13, 24
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x16, fflags, x13
fence.i
srai x20, x13, 29
c.sub x15, x14
fcvt.lu.d x20, f15, dyn
csrrs x14, fflags, x0
li x2, 2415919055
c.ldsp x16, 0(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fcvt.lu.s x18, f15, dyn
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x17, x15, 29
fcvt.d.wu f13, x17
csrrs x15, fflags, x0
xor x13, x15, x13
andi x17, x20, 1362
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fminm.s f20, f15, f19
csrrs x17, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x19, x17
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f14, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f20, f20, f18
csrrs x15, fflags, x0
fcvt.wu.d x18, f20, dyn
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulw x16, x18, x17
fence.i
c.addi x15, 13
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f16, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.subw x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x20, x13, x16
div x17, x20, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f18, f17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f16, x13, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3148728205 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.tso
fcvt.s.d f19, f17, rtz
csrrs x18, fflags, x0
fcvtmod.w.d x19, f20, rtz
csrrs x18, fflags, x0
fsgnjx.s f16, f15, f14
csrrs x13, fflags, x0
c.slli x15, 45
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 6(x9)
fltq.d x14, f18, f19
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x13, x17, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x19, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
divu x15, x18, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 489715141 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 170805134 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x15
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srlw x19, x17, x17
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x15, x19
fdiv.s f17, f19, f19, dyn
csrrs x14, fflags, x0
fsqrt.d f17, f19, rne
csrrs x19, fflags, x0
fsgnjn.d f15, f18, f15
csrrs x16, fflags, x0
fence.i
fmin.d f20, f14, f18
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.d f19, f15, f14, rup
csrrs x14, fflags, x0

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