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
li x13, 0x4277457aacc525a7
li x14, 0x49d21e4dbfbbd5cf
li x15, 0x41571b629f87730e
li x16, 0x1820aa9293318748
li x17, 0x8aa92455308d54ff
li x18, 0xcecd105a7209745
li x19, 0xe141053c4db7cc34
li x20, 0x8e218845c87c9a62
li x8, 0x4f6f9ed53f62d9b7
fmv.d.x f13, x8
li x8, 0xd731c9b6e0b96fec
fmv.d.x f14, x8
li x8, 0x64ff759c2d214cd3
fmv.d.x f15, x8
li x8, 0x5d324fd0bc9240f4
fmv.d.x f16, x8
li x8, 0x3b473af90f3abcd0
fmv.d.x f17, x8
li x8, 0x49967f926fce3fa1
fmv.d.x f18, x8
li x8, 0x15887814ac30ad85
fmv.d.x f19, x8
li x8, 0x7fcf70a3a1d185c8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x521f3593b5d38ce
sd x10, 0(x9)
li x10, 0x5e0b8382dbff5b5
sd x10, 8(x9)
li x10, 0xce9dcc12748c6a64
sd x10, 16(x9)
li x10, 0xef15f6dee8ed5675
sd x10, 24(x9)
li x10, 0x50ca67aa2c70f0d6
sd x10, 32(x9)
li x10, 0xc96a49465ec92db6
sd x10, 40(x9)
li x10, 0x459be5078c4cba94
sd x10, 48(x9)
li x10, 0x16a14e47bae53d46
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
fence.tso
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x20, x18
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 4(x8)
csrrs x15, fflags, x0
fence.i
csrrsi x19, dcsr, 19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
sraiw x16, x18, 26
fence.i
mulhsu x19, x19, x13
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, rne
csrrs x17, fflags, x0
divw x14, x20, x17
fltq.s x17, f16, f14
csrrs x13, fflags, x0
divuw x20, x20, x16
fmsub.s f16, f16, f17, f16, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f17, f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x15, x17, 243
li x12, 2415919061
sh x15, 2(x12)
fminm.s f19, f13, f18
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srai x18, x19, 63
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
div x20, x15, x15
fmul.d f15, f20, f13, rne
csrrs x16, fflags, x0
li x2, 2415919035
c.sdsp x13, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f16, f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f14, 8.0
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x15
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sraw x20, x20, x18
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.add x19, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x18
csrrs x16, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 14(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, 21
c.ebreak
fmsub.s f17, f17, f15, f20, dyn
csrrs x18, fflags, x0
or x20, x20, x16
li x8, 2415919065
lw x13, 11(x8)
c.subw x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -3595196764757848211 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -698351313687999251 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x13, x16, x14
fmax.d f17, f15, f19
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x18, x17
li x12, 2415919053
c.lw x15, 16(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrsi x17, fflags, 11
fsgnj.d f13, f17, f17
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sll x17, x13, x18
fence.i
fence.i
li x8, 2415919071
lw x20, 3(x8)
fleq.s x14, f13, f15
csrrs x18, fflags, x0
xor x18, x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x16
c.addiw x13, -24
li x2, 2415919044
c.swsp x20, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x17, x19, x13
csrrci x14, fcsr, 6
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x19, dyn
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f20, f13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srai x15, 31
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fcvt.w.d x19, f15, rmm
csrrs x15, fflags, x0
li x9, 2415919041
c.ld x15, 8(x9)
fdiv.d f15, f18, f18, rup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x16
sltiu x16, x14, 1392
froundnx.s f14, f13, rmm
csrrs x14, fflags, x0
fminm.d f19, f16, f14
csrrs x18, fflags, x0
rem x15, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1090585804
csrrc x18, dcsr, x19
fence.i
li x10, 2415919040
lhu x17, 13(x10)
fence.i
fmadd.s f18, f20, f16, f15, rtz
csrrs x18, fflags, x0
fcvt.lu.d x20, f16, rtz
csrrs x17, fflags, x0
li x20, 4399380429102046748
csrrs x15, cycle, x20
fnmadd.s f13, f18, f17, f19, rne
csrrs x13, fflags, x0
csrrsi x19, instret, 16
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x16, x17, 5
li x18, 1 # SDModel boundary_value: integer boundary operand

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