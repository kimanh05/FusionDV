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
li x13, 0x5f425ca08074236a
li x14, 0x544649249afd3f7c
li x15, 0xd6ab5ad8a28253bc
li x16, 0x9519fc380eac2e7f
li x17, 0x726511ab21722c09
li x18, 0x71529fa7e106e2ad
li x19, 0x556db997f31ece30
li x20, 0xeeb1431af5261465
li x8, 0x3ca2fef4db5a1bfb
fmv.d.x f13, x8
li x8, 0x895f951edbf3da73
fmv.d.x f14, x8
li x8, 0xafeae2fe62de351c
fmv.d.x f15, x8
li x8, 0xd9832bd5da402217
fmv.d.x f16, x8
li x8, 0xcb042c82b6ddbf3e
fmv.d.x f17, x8
li x8, 0xf6d01f178ad74a8c
fmv.d.x f18, x8
li x8, 0xdd5fdc64af5dc376
fmv.d.x f19, x8
li x8, 0xb9fda78f77fdb718
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe3c4b7d819c045dd
sd x10, 0(x9)
li x10, 0x9bdeaac5be9fbe31
sd x10, 8(x9)
li x10, 0x800ec10e2954df1f
sd x10, 16(x9)
li x10, 0x78314920d248b2d0
sd x10, 24(x9)
li x10, 0x3805696d5256bd54
sd x10, 32(x9)
li x10, 0xa19727990df0a7c9
sd x10, 40(x9)
li x10, 0x87ba564483c433d1
sd x10, 48(x9)
li x10, 0xbaaa710d99ed0d1e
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
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x13, x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.andi x15, -18
mulhu x15, x13, x18
fsgnj.s f18, f17, f19
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, -15
slliw x18, x17, 22
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x15, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.sub x13, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 4(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x18, x15
li x16, -9223372036854775786
csrrc x14, mcause, x16
fli.s f17, 65536.0
csrrs x16, fflags, x0
li x11, 2415919032
c.ld x15, 8(x11)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.d f14, f19, f17
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x18, x15
sltiu x13, x14, -1582
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f17, f20, f19
csrrs x20, fflags, x0
fence.i
fence.i
fmsub.d f19, f18, f20, f14, rmm
csrrs x13, fflags, x0
fmadd.s f17, f13, f17, f16, rdn
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x16, 38
fadd.s f15, f13, f13, dyn
csrrs x14, fflags, x0
csrrsi x19, instret, 9
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x19, x18, 51
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x15, x13
flt.s x20, f19, f14
csrrs x13, fflags, x0
mulh x18, x20, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x15, x16
feq.s x18, f15, f16
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
xori x13, x17, 1918
remuw x20, x14, x15
fclass.d x15, f14
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fence.i
remw x16, x13, x20
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x15, x16
mul x20, x17, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
c.mv x14, x19
c.li x15, 1
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f16, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x15, x18, x14
fltq.d x15, f14, f16
csrrs x15, fflags, x0
add x16, x14, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x19, 1833618600839940835
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrc x14, cycle, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x18, x18, -743
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x15, x13
mulhu x13, x16, x19
fcvt.wu.d x15, f20, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.w x19, f16
csrrs x14, fflags, x0
fence.i
c.li x13, 2
fence.i
fadd.s f17, f14, f18, rne
csrrs x17, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 10(x11)
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x15, x16, 792
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f18, f14, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x17, 13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fminm.s f16, f18, f15
csrrs x19, fflags, x0
fdiv.d f13, f14, f19, dyn
csrrs x19, fflags, x0
li x8, 2415919046
sd x14, 4(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.d f20, f13, f18, f17, rdn
csrrs x15, fflags, x0
slt x20, x17, x19
fsgnjn.d f19, f14, f17
csrrs x14, fflags, x0
fsgnj.s f17, f20, f16
csrrs x19, fflags, x0
csrrwi x18, dpc, 30
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x16
csrrs x13, fflags, x0
li x2, 2415919060
c.swsp x16, 4(sp)
fmaxm.d f16, f18, f13
csrrs x14, fflags, x0
fcvt.d.s f13, f13
csrrs x15, fflags, x0
li x10, 2415919037
fsd f18, 9(x10)
csrrs x20, fflags, x0
fmul.s f13, f20, f18, rup
csrrs x14, fflags, x0
li x8, 2415919032
sw x20, 3(x8)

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