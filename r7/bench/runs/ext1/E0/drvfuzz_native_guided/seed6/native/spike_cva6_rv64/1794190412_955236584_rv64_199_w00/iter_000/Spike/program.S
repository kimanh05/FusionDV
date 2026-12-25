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
li x13, 0x83fb66c2a691139f
li x14, 0x56612030dc0d32bd
li x15, 0xc92aa49193b8bfbf
li x16, 0xdfaa03cf78393d22
li x17, 0x98db5c7c48484916
li x18, 0xb0175b1fc10d30d3
li x19, 0x28d04ac9df77de7
li x20, 0xc87473b1d34285a
li x8, 0x8725876a5bad0bbb
fmv.d.x f13, x8
li x8, 0x43e939e3343d49e0
fmv.d.x f14, x8
li x8, 0x217ea74d805074fe
fmv.d.x f15, x8
li x8, 0x3ba30460678483fa
fmv.d.x f16, x8
li x8, 0x649378e8299d2aa8
fmv.d.x f17, x8
li x8, 0x38a449ba2d47e35b
fmv.d.x f18, x8
li x8, 0xe94ad560b836a4bc
fmv.d.x f19, x8
li x8, 0xbb312b73c5adf015
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdd6d80db40d444f8
sd x10, 0(x9)
li x10, 0x482da1856cab8508
sd x10, 8(x9)
li x10, 0x640451a1dea1bdff
sd x10, 16(x9)
li x10, 0x4b8edfd5870f290f
sd x10, 24(x9)
li x10, 0xf77d24164d30e6d6
sd x10, 32(x9)
li x10, 0xfaf2429c45d01a0d
sd x10, 40(x9)
li x10, 0xdf00c739792c4d65
sd x10, 48(x9)
li x10, 0x90ccf374728db01a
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
sllw x19, x19, x13
fmadd.s f17, f16, f13, f20, rdn
csrrs x18, fflags, x0
fminm.d f13, f14, f17
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 0
fleq.d x19, f15, f14
csrrs x19, fflags, x0
c.li x18, -11
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x13, x16
fence.i
fmadd.s f14, f20, f18, f17, dyn
csrrs x18, fflags, x0
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 4(sp)
fcvt.s.l f17, x16, dyn
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
subw x17, x15, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x14, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x18, x13
li x9, 2415919050
lwu x20, 15(x9)
fence.i
fltq.d x13, f14, f19
csrrs x15, fflags, x0
xori x20, x20, -1437
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 4(x12)
divu x14, x17, x17
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -6191350670728836858 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4696436479051254904 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f16, f17, f17, f19, rup
csrrs x13, fflags, x0
srl x17, x13, x20
divu x19, x15, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x14, dyn
csrrs x19, fflags, x0
c.xor x13, x15
fence.tso
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.d f20, f20, dyn
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x13, x19, 1
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x20, dyn
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x18, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 15
csrrs x19, fflags, x14
c.lui x14, 0xfffe1
li x9, 2415919043
ld x15, 0(x9)
c.slli x16, 14
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, -1 # SDModel boundary_value: integer boundary operand
addiw x17, x20, 1412
fsgnjx.d f19, f13, f13
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x20, x14, 18
fmv.w.x f13, x13
csrrs x13, fflags, x0
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
sltu x16, x20, x13
fcvt.d.s f18, f19
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
div x20, x20, x18
fence.i
fmsub.d f18, f17, f19, f13, rtz
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f16, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.lu f19, x15, dyn
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x19, x16, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x18, x18, -1821
li x13, -1 # SDModel boundary_value: integer boundary operand
c.add x19, x13
fsqrt.s f20, f13, rne
csrrs x20, fflags, x0
fcvt.wu.s x15, f15, dyn
csrrs x15, fflags, x0
mul x19, x15, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 22
sub x13, x20, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
froundnx.s f15, f13, dyn
csrrs x14, fflags, x0
fcvt.d.l f15, x14, rmm
csrrs x14, fflags, x0
fence.i
fdiv.d f14, f13, f15, rdn
csrrs x18, fflags, x0
li x9, 2415919060
fsd f17, 3(x9)
csrrs x19, fflags, x0
fadd.d f20, f14, f18, rup
csrrs x14, fflags, x0
fsgnjx.d f13, f19, f19
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, rdn
csrrs x15, fflags, x0
fence.i
remuw x20, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f20, -1.0
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x13, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 47
li x16, -8171864773553866399
csrrc x17, mscratch, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fleq.d x19, f18, f19
csrrs x20, fflags, x0
c.addw x13, x14
fmin.d f13, f20, f20
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand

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