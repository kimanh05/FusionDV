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
li x13, 0x9b3dc9db31ac207
li x14, 0x26af62eefbc32449
li x15, 0xb2fef5cca3fe531c
li x16, 0x28169d4bb7862f63
li x17, 0xe820402d069683b6
li x18, 0x8a478b7c0ef03f2d
li x19, 0xac675732dba9572a
li x20, 0x44ca9bd7b638ede7
li x8, 0xe1e2112892bfda57
fmv.d.x f13, x8
li x8, 0xeec810cfdab9dab4
fmv.d.x f14, x8
li x8, 0x5dd43e860db2d6e3
fmv.d.x f15, x8
li x8, 0xc9883827436be4f4
fmv.d.x f16, x8
li x8, 0x1df4a8d486c9a055
fmv.d.x f17, x8
li x8, 0xca837795b01189c5
fmv.d.x f18, x8
li x8, 0xca5238fc5c10500a
fmv.d.x f19, x8
li x8, 0x5e91d6f0e8285e01
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x971be6304c8cc174
sd x10, 0(x9)
li x10, 0x8d1f97e8c17715ad
sd x10, 8(x9)
li x10, 0xbb7d61846d3c116
sd x10, 16(x9)
li x10, 0x66a930d410999cc4
sd x10, 24(x9)
li x10, 0x23a2408206de3f4d
sd x10, 32(x9)
li x10, 0xa7e078dbb6e96052
sd x10, 40(x9)
li x10, 0x68273eab54805c94
sd x10, 48(x9)
li x10, 0xad0ee37cb6879979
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
srlw x13, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919032
c.ldsp x14, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.s x17, f13, f18
csrrs x18, fflags, x0
fence.i
li x19, 7369828470390773416
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrc x14, time, x19
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f18, f20, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.d x14, f19, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltu x15, x20, x13
li x11, 2415919048
lwu x17, 2(x11)
fclass.s x13, f15
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slti x20, x16, 726
fmv.x.d x19, f20
csrrs x14, fflags, x0
mulh x17, x20, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x18
flt.d x15, f16, f13
csrrs x17, fflags, x0
c.subw x13, x13
fcvt.s.d f13, f16, dyn
csrrs x14, fflags, x0
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 3(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
fround.d f13, f15, rmm
csrrs x18, fflags, x0
li x2, 2415919034
c.ldsp x18, 0(sp)
fli.d f18, min
csrrs x13, fflags, x0
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f17, f19, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slti x15, x16, 1963
mul x14, x18, x14
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
subw x20, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fround.d f19, f18, rmm
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x19, -25
c.add x20, x20
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 3(x8)
fminm.s f15, f19, f13
csrrs x15, fflags, x0
sltiu x15, x20, -283
li x2, 2415919044
c.ldsp x13, 8(sp)
li x16, -1116019606538518347
csrrc x19, mtval, x16
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fmin.d f16, f17, f16
csrrs x13, fflags, x0
fence.i
srlw x16, x19, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.l f17, x20, dyn
csrrs x14, fflags, x0
c.addiw x20, -3
fence.i
c.li x16, -32
srl x18, x18, x18
fround.d f17, f20, dyn
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, dyn
csrrs x16, fflags, x0
fence.i
rem x20, x19, x16
mulw x15, x18, x13
fclass.d x18, f14
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x17, x19, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x19
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 44
fmax.s f14, f14, f15
csrrs x14, fflags, x0
fli.d f13, 0.375
csrrs x13, fflags, x0
fsgnjn.s f17, f14, f18
csrrs x14, fflags, x0
remuw x14, x14, x17
fle.d x16, f20, f13
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x13, x18, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x14
fence.i
slt x19, x19, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x14, x18
mulhsu x14, x18, x13
c.ebreak
xor x16, x16, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x14
fminm.s f14, f20, f19
csrrs x20, fflags, x0
fcvt.d.lu f13, x17, dyn
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x8)
fmadd.s f17, f17, f14, f20, dyn
csrrs x13, fflags, x0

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