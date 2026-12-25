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
li x13, 0xe9b80bd5a1da788b
li x14, 0xa266dbb26c5ae22f
li x15, 0x44e5b6efd847e4cc
li x16, 0x9fb664d7e2a3166d
li x17, 0xe2fd85b8e86b6528
li x18, 0xa28d90ae1065ec3
li x19, 0x32d45251cacf0615
li x20, 0x63e50595e65af23a
li x8, 0xcdeb62ebf0eab058
fmv.d.x f13, x8
li x8, 0xa35c0631e84a4d5e
fmv.d.x f14, x8
li x8, 0x8d612496b10dc054
fmv.d.x f15, x8
li x8, 0xbaa7ecf3a280796b
fmv.d.x f16, x8
li x8, 0xd481afadb18be348
fmv.d.x f17, x8
li x8, 0x6dda267636ad7a89
fmv.d.x f18, x8
li x8, 0x127d938874c36ab6
fmv.d.x f19, x8
li x8, 0xb73e64dde37b134
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xef681626f44190e6
sd x10, 0(x9)
li x10, 0x21be12aff4580b75
sd x10, 8(x9)
li x10, 0x9291a9f333cfe89b
sd x10, 16(x9)
li x10, 0x46ff4a3026b7509c
sd x10, 24(x9)
li x10, 0xd25b2a9182e0a99e
sd x10, 32(x9)
li x10, 0xa6f8e3daeac2dab6
sd x10, 40(x9)
li x10, 0xca410e91aed47b5c
sd x10, 48(x9)
li x10, 0x1bf4d831ab6ce8e4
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
fcvt.l.s x15, f19, rmm
csrrs x18, fflags, x0
fleq.d x19, f17, f15
csrrs x15, fflags, x0
fle.d x16, f18, f16
csrrs x19, fflags, x0
c.li x14, 3
fcvt.lu.d x17, f19, rtz
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 60
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x19, x16
fence.tso
li x15, -4574332747849768943
csrrw x13, mtval2, x15
fence.i
sraiw x14, x20, 27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x17
csrrs x18, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 4(x12)
csrrs x14, fflags, x0
divuw x16, x19, x19
li x2, 2415919060
c.ldsp x17, 16(sp)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x15, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
andi x15, x20, 2030
fle.d x14, f14, f19
csrrs x13, fflags, x0
sltiu x17, x19, -865
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.subw x13, x13
fclass.d x19, f13
csrrs x14, fflags, x0
csrrsi x15, cycle, 7
li x2, 2415919064
c.lwsp x14, 4(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 4(x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fmadd.s f18, f14, f16, f13, rne
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f18, 0x1.0p-8
csrrs x14, fflags, x0
c.xor x14, x13
flt.d x17, f19, f15
csrrs x15, fflags, x0
srai x18, x16, 59
fli.d f16, nan
csrrs x15, fflags, x0
fcvt.s.d f20, f16, rmm
csrrs x14, fflags, x0
fround.s f13, f14, dyn
csrrs x15, fflags, x0
c.or x14, x14
fminm.s f18, f19, f14
csrrs x14, fflags, x0
c.lui x17, 0x11
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fclass.s x20, f20
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x20, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x20, x16
li x2, 2415919037
c.lwsp x16, 4(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli x14, x13, 63
remuw x16, x16, x14
divw x19, x20, x18
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 12(x9)
fence.i
fcvt.l.s x16, f13, rne
csrrs x19, fflags, x0
li x13, -1968613026016686730
csrrs x13, mscratch, x13
li x20, -8436061409288660856
csrrc x13, mscratch, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
fcvt.wu.d x15, f16, rup
csrrs x15, fflags, x0
fence.i
li x8, 2415919071
lhu x13, 9(x8)
fmsub.s f14, f19, f20, f14, dyn
csrrs x20, fflags, x0
srli x15, x15, 55
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8322751193023305505 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2727497551361352710 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f17, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fcvt.d.l f13, x16, rup
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x19, x19
fmv.x.d x15, f18
csrrs x13, fflags, x0
slt x15, x17, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fmadd.s f15, f20, f19, f18, rup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x18, x20
mulhu x14, x13, x18
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x10)
fminm.s f14, f18, f14
csrrs x19, fflags, x0
fadd.s f13, f14, f15, rtz
csrrs x15, fflags, x0
remu x18, x17, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x17, x14
li x13, 4208195404425403540
csrrs x18, mtval2, x13
fclass.s x13, f20
csrrs x15, fflags, x0
ori x15, x14, 1949
fmsub.s f14, f19, f15, f15, rne
csrrs x16, fflags, x0
fence.i
fli.s f15, 0.375
csrrs x17, fflags, x0
mulhu x19, x19, x17
c.nop
c.nop
c.andi x15, 10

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