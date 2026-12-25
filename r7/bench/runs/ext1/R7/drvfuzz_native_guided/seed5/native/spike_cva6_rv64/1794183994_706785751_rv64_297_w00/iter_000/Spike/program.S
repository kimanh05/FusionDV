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
li x13, 0xb351711808274ef2
li x14, 0xced175713cef436f
li x15, 0x87ba728faba531bc
li x16, 0xa257b83d8e162833
li x17, 0xe062a5f4f2a21aa3
li x18, 0xaa2e63136f99e1ab
li x19, 0x9faf9ba1d079ffbe
li x20, 0x5e54cebcfa3c7a9b
li x8, 0xf98c348f5850f128
fmv.d.x f13, x8
li x8, 0x7034cf64b65d8015
fmv.d.x f14, x8
li x8, 0xbe8f910d3c66197d
fmv.d.x f15, x8
li x8, 0x79cce053140d3a69
fmv.d.x f16, x8
li x8, 0x8f62895ae494b5e8
fmv.d.x f17, x8
li x8, 0x22c6fc835fc6f54c
fmv.d.x f18, x8
li x8, 0x59a6a504c0cf6633
fmv.d.x f19, x8
li x8, 0xe704608c276fad92
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7a716e5d51096772
sd x10, 0(x9)
li x10, 0xee37969d853afc94
sd x10, 8(x9)
li x10, 0x839484189402a61
sd x10, 16(x9)
li x10, 0xcbd40b873501db1a
sd x10, 24(x9)
li x10, 0x7a24fda9901fc45d
sd x10, 32(x9)
li x10, 0x7330ca0ed302a293
sd x10, 40(x9)
li x10, 0x896a93e77e37637b
sd x10, 48(x9)
li x10, 0xbbafbd286eb298e8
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
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -7815991652884474751 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -820291474562673052 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.d x17, f18
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 2(x8)
fmsub.s f14, f13, f19, f16, dyn
csrrs x16, fflags, x0
fence.i
fclass.s x17, f20
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sll x18, x16, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 29
div x14, x15, x19
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 7(x12)
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x17, fflags, x0
fence.i
andi x13, x14, 1039
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.subw x14, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x15, x19, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
slti x16, x18, 140
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x14
flt.d x17, f14, f13
csrrs x13, fflags, x0
fcvt.d.s f20, f19
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x17
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 45
fmv.x.w x15, f20
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 0(sp)
addw x14, x19, x19
csrrwi x14, mtval2, 30
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x19, x19, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fsgnjx.s f14, f17, f20
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
andi x15, x19, -868
mul x15, x18, x14
fence.i
fsqrt.s f20, f15, rmm
csrrs x16, fflags, x0
li x10, 2415919059
lb x19, 12(x10)
li x11, 2415919063
flw f16, 15(x11)
csrrs x20, fflags, x0
fsgnjn.d f15, f14, f14
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.d x13, f20
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 3(x9)
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 9(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 833941469973524250
csrrw x20, mtval2, x17
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x13, x16, x14
li x2, 2415919069
c.ldsp x18, 0(sp)
fnmadd.s f16, f17, f18, f15, dyn
csrrs x19, fflags, x0
fence.i
fminm.d f19, f17, f17
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x14, x17
fminm.s f17, f14, f20
csrrs x17, fflags, x0
c.lui x17, 0x1f
srliw x19, x17, 13
fcvt.d.s f18, f18
csrrs x18, fflags, x0
divuw x18, x20, x13
fround.s f13, f17, rdn
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x13, x20
rem x15, x13, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x15
sltu x20, x17, x13
divuw x19, x14, x18
fli.d f14, nan
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x20, x18
divuw x13, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f15, f20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.d x18, f18, f19
csrrs x20, fflags, x0
remw x15, x18, x17
fence.i
csrrwi x13, mtval2, 22
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4249922822 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2086744830 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f14, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x10)
fsub.d f17, f13, f18, dyn
csrrs x15, fflags, x0
li x10, 2415919072
c.sd x15, 16(x10)
fminm.s f17, f18, f19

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