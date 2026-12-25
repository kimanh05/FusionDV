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
li x13, 0x8e3f4ee200ed10ea
li x14, 0x2d83287286a714a9
li x15, 0x2533b048227d5e2f
li x16, 0x6dd7543d825017ef
li x17, 0x9d19e4cd3eb2f975
li x18, 0x4be462ca23acf6ca
li x19, 0x9f7263b35922b59d
li x20, 0xc1a55ffbb483698f
li x8, 0x24925d032af7d4ea
fmv.d.x f13, x8
li x8, 0x7d8bd24f9a036300
fmv.d.x f14, x8
li x8, 0xc6eff0ef8b422314
fmv.d.x f15, x8
li x8, 0xaaea605e05c93fe6
fmv.d.x f16, x8
li x8, 0x29590f2dee3b8ed9
fmv.d.x f17, x8
li x8, 0x86dedc4bb143fe09
fmv.d.x f18, x8
li x8, 0x7c2d31eb384e14ed
fmv.d.x f19, x8
li x8, 0xfa17176df75a5e4f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc198a488a27a0954
sd x10, 0(x9)
li x10, 0xf6395d38dc3dbde2
sd x10, 8(x9)
li x10, 0x9dfdc8eaf4b7a9a0
sd x10, 16(x9)
li x10, 0x3cbf2ba9da78e525
sd x10, 24(x9)
li x10, 0x3f40364b7701959a
sd x10, 32(x9)
li x10, 0xd8936d7bf625fdc5
sd x10, 40(x9)
li x10, 0xbbe90a188bfdd3ea
sd x10, 48(x9)
li x10, 0xb4a94580ccf510f5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
remuw x13, x16, x13
mulh x13, x20, x14
csrrsi x17, mcause, 1
fence.i
li x2, 2415919055
c.ldsp x16, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srlw x19, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
sltu x13, x16, x19
fence.i
c.add x15, x18
fcvt.w.s x18, f13, rdn
csrrs x19, fflags, x0
fmaxm.s f17, f18, f14
csrrs x13, fflags, x0
remu x19, x16, x13
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x19, x13, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
ori x20, x13, 1268
csrrwi x17, dpc, 3
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x18, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fsgnjn.d f19, f18, f18
csrrs x15, fflags, x0
froundnx.s f14, f14, dyn
csrrs x19, fflags, x0
li x2, 2415919067
c.sdsp x16, 0(sp)
ori x19, x20, 207
fsgnjx.s f17, f14, f14
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x14
addi x18, x17, 702
li x13, -9223372036854775786
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x17, mcause, x13
li x10, 2415919049
ld x17, 16(x10)
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 14(x11)
fence.i
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x10)
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 6(x11)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fclass.d x18, f20
csrrs x14, fflags, x0
fcvt.s.l f20, x18, dyn
csrrs x17, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 11(x11)
fnmadd.s f15, f14, f19, f15, rup
csrrs x14, fflags, x0
c.nop
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 7(x8)
csrrs x13, fflags, x0
fadd.s f18, f14, f19, rdn
csrrs x18, fflags, x0
fence.i
fnmadd.d f13, f14, f14, f14, rtz
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x10)
fadd.d f14, f18, f16, dyn
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x18
fmv.x.d x17, f16
csrrs x18, fflags, x0
csrrwi x17, fflags, 2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f19, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.s x13, f18
csrrs x13, fflags, x0
fence.i
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x18, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.ebreak
fsgnjx.s f19, f15, f17
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
fnmadd.d f18, f20, f17, f15, rup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x14, x15
li x2, 2415919048
c.ldsp x15, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f14, f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srliw x17, x17, 2
li x12, 2415919049
lbu x13, 2(x12)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
divw x17, x20, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x15, x16, x14
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 3(x10)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x13, x19
fence.i
li x10, 2415919042
c.ld x14, 8(x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x16, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x16, x15, x20
fcvt.w.s x18, f20, rdn
csrrs x20, fflags, x0
fleq.d x20, f14, f20
csrrs x18, fflags, x0
fmin.d f16, f17, f17
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.d f15, f19, f19
csrrs x20, fflags, x0
c.add x17, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x19, x18, x15
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x17, x15
fcvt.s.d f14, f19, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, 242
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f18, f16, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f14, f17, f15
csrrs x16, fflags, x0
fsgnjn.d f17, f20, f13
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup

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