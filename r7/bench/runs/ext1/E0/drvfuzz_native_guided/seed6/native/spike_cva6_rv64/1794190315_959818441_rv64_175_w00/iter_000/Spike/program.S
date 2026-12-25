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
li x13, 0x7398f5defeb5f880
li x14, 0xde4acdefe2458650
li x15, 0x3b89761ac7131863
li x16, 0xedc32e2fb70925d9
li x17, 0x8a9182f8cc09cc5a
li x18, 0x46c23f4cb9272638
li x19, 0xac48c8872415a799
li x20, 0x2b0902212dcb2ab3
li x8, 0x13af412089bfd3b
fmv.d.x f13, x8
li x8, 0xfe81c88a922c9670
fmv.d.x f14, x8
li x8, 0x2ac5681aaa45319a
fmv.d.x f15, x8
li x8, 0x1464b90fe2ced8fb
fmv.d.x f16, x8
li x8, 0x37200f539adbe90c
fmv.d.x f17, x8
li x8, 0x64b0ec3a2c4007e5
fmv.d.x f18, x8
li x8, 0x5a5efc47245ba0b5
fmv.d.x f19, x8
li x8, 0xf31772c6105e4ff1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc036b1455147af91
sd x10, 0(x9)
li x10, 0x6790ddd744ddc8c7
sd x10, 8(x9)
li x10, 0xd638bbb8d447ecd8
sd x10, 16(x9)
li x10, 0xfafd6be1327a4e55
sd x10, 24(x9)
li x10, 0x75ac8e919e614c69
sd x10, 32(x9)
li x10, 0x951b2f29ab63b364
sd x10, 40(x9)
li x10, 0x4ae5d53a8d7c4347
sd x10, 48(x9)
li x10, 0xc6c67d47c6218056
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
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x20, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
sltiu x13, x19, 956
mulhsu x17, x14, x20
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x13, x19
fence.i
li x11, 2415919050
fsw f18, 16(x11)
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sll x18, x14, x20
fence.i
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 5(x10)
remu x18, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.d f18, f15, f15, f15, dyn
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x17, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x14, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x18, x17
li x12, 2415919072
fld f19, 13(x12)
csrrs x14, fflags, x0
lui x18, 16384
c.srli x13, 40
mulhsu x13, x17, x14
fleq.s x16, f16, f15
csrrs x14, fflags, x0
mulh x14, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x16, rtz
csrrs x20, fflags, x0
c.andi x14, -18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addiw x18, 25
fsgnjn.s f19, f20, f16
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x13, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x13
fcvt.s.w f20, x15, rne
csrrs x18, fflags, x0
slti x18, x13, -328
csrrsi x14, mtval2, 6
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fcvt.l.d x16, f18, rne
csrrs x18, fflags, x0
c.subw x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f16, f18, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919060
lw x15, 2(x11)
fence.i
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f13, f19, f14
csrrs x20, fflags, x0
fence.i
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 4(sp)
fmv.x.d x13, f14
csrrs x16, fflags, x0
li x2, 2415919052
c.lwsp x14, 0(sp)
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x19
csrrs x20, fflags, x0
fsub.s f20, f17, f17, dyn
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.add x19, x15
li x15, 6497928327313478752
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x17, dpc, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f20, f14, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x19, x15, 205
sraiw x16, x18, 9
li x15, 1731511698040134717
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrs x20, mtval, x15
fcvt.wu.s x16, f18, rdn
csrrs x18, fflags, x0
flt.s x13, f16, f16
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x19, x17, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x17, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
sraiw x15, x13, 20
froundnx.s f20, f15, rne
csrrs x20, fflags, x0
c.addi x13, -32
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f16, f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.lui x19, 0x14
froundnx.s f14, f20, rne
csrrs x17, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 16(x12)
fleq.d x13, f15, f17
csrrs x20, fflags, x0
fminm.d f19, f20, f20
csrrs x20, fflags, x0
c.li x18, -17
li x8, 2415919045
c.ld x13, 16(x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x19
or x16, x13, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x20, x14, 22
fclass.d x17, f18
csrrs x18, fflags, x0
fsqrt.d f19, f20, rdn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup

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