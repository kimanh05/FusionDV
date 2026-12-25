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
li x13, 0x65fb81263b27e80a
li x14, 0xafded4a80c2e6812
li x15, 0xa75ad5cfb7553183
li x16, 0x40962e42ed616e4a
li x17, 0x4285157b6915807a
li x18, 0xfb1f82d77adfb27c
li x19, 0x67e85093c2004f9f
li x20, 0x2ea975d76a005310
li x8, 0xa02ce8d56dd7b002
fmv.d.x f13, x8
li x8, 0x71e549b753920c9e
fmv.d.x f14, x8
li x8, 0x6cf661871a51eba6
fmv.d.x f15, x8
li x8, 0x49a031040e2b87d6
fmv.d.x f16, x8
li x8, 0xab8bef5a7ff98fa0
fmv.d.x f17, x8
li x8, 0xf69467f4b9b331ac
fmv.d.x f18, x8
li x8, 0x3187fbed616fb2f3
fmv.d.x f19, x8
li x8, 0xc0bb2256f61ff0c0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xee3ee0ad37562750
sd x10, 0(x9)
li x10, 0x868e8de8d5eda1ff
sd x10, 8(x9)
li x10, 0x5a7ab3f00c6fe95a
sd x10, 16(x9)
li x10, 0xe68a7a9599c355d0
sd x10, 24(x9)
li x10, 0xa0a4a27606a0dd24
sd x10, 32(x9)
li x10, 0x5c05542b450a50f8
sd x10, 40(x9)
li x10, 0xfb1cc628989d95c0
sd x10, 48(x9)
li x10, 0xe443879bc767462
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x15, x17
li x9, 2415919033
lh x19, 2(x9)
csrrci x18, instret, 20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x20, x19
fcvt.d.w f20, x17
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x20, x17
fli.s f17, 0x1.0p-3
csrrs x20, fflags, x0
div x13, x14, x16
c.srli x15, 29
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, dyn
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x16, x13, 47
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x19, f13, f16
csrrs x16, fflags, x0
c.slli x17, 18
li x11, 2415919038
fld f16, 14(x11)
csrrs x14, fflags, x0
li x8, 2415919071
c.sw x14, 8(x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x13, x20, x17
li x9, 2415919039
sw x14, 0(x9)
andi x17, x19, -664
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x15
fence.i
fround.s f20, f18, rdn
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
andi x19, x15, 1423
fmax.d f14, f20, f18
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 230580030 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2061409347 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f15, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
fcvt.lu.s x13, f13, rdn
csrrs x19, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 3(x9)
csrrci x18, mtval, 26
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 40
fsgnjn.d f18, f15, f19
csrrs x15, fflags, x0
fence.i
fadd.d f15, f15, f18, dyn
csrrs x20, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, -1581
fle.s x13, f15, f20
csrrs x20, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 13(x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x20, x18
li x8, 2415919036
lhu x19, 9(x8)
fltq.s x19, f17, f19
csrrs x16, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 10(x8)
csrrs x20, fflags, x0
fleq.d x13, f13, f19
csrrs x13, fflags, x0
lui x16, 323584
fence.i
li x20, 5264686000451297282
csrrs x18, dscratch1, x20
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 51
fadd.d f17, f20, f20, rdn
csrrs x20, fflags, x0
addw x16, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi x19, -19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x13
mulw x17, x18, x13
fsub.s f20, f17, f17, rmm
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x20, x13
fli.d f19, inf
csrrs x20, fflags, x0
fmax.s f20, f15, f15
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x17, x15, 26
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
c.xor x14, x14
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f20, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f16, f20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
fnmsub.s f16, f17, f16, f16, rtz
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x15, x13, x20
li x17, 3144910921593119746
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x15, time, x17
li x11, 2415919062
c.sw x14, 0(x11)
mulw x20, x20, x17
addw x16, x14, x20
fltq.d x19, f16, f19
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x20, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f14, f19, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.add x20, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x16, rtz
csrrs x16, fflags, x0
fence.i
c.sub x15, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x20
csrrs x13, fflags, x0
fltq.d x18, f14, f15
csrrs x13, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 12(x10)
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x14, x20, x13
fmv.d.x f14, x20
csrrs x16, fflags, x0
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x19, x18, 9
c.ebreak
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x13, x19
li x13, -7795559516301527364
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x16, mtval2, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -6313304129102536718 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 6234584945878025455 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f16, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.d f19, f16, f18, dyn
csrrs x19, fflags, x0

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