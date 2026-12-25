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
li x13, 0x3bdccd003becada
li x14, 0xb1efc5becdc9f339
li x15, 0x3004e70272ed3328
li x16, 0xb6fd121da3a0c584
li x17, 0x4cf0bee5840e77e1
li x18, 0xc3896daa1c9248e7
li x19, 0x4aac4d63e8c5fd2d
li x20, 0xeb5aa8982622151c
li x8, 0xc70e6fdc514524df
fmv.d.x f13, x8
li x8, 0xfa035cf0457acef1
fmv.d.x f14, x8
li x8, 0x3469efdd4ebc8e3b
fmv.d.x f15, x8
li x8, 0xf6a1e81e55f3ab4a
fmv.d.x f16, x8
li x8, 0x39b7a77a235e2fe5
fmv.d.x f17, x8
li x8, 0x37426c384bf81750
fmv.d.x f18, x8
li x8, 0xf337ac9677c10fb6
fmv.d.x f19, x8
li x8, 0x3ac16da906c3da40
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3a1b25f9ecdface2
sd x10, 0(x9)
li x10, 0x488d3d896b8eb1ff
sd x10, 8(x9)
li x10, 0x82fb3b23e32b817d
sd x10, 16(x9)
li x10, 0x32ffba76a27311a9
sd x10, 24(x9)
li x10, 0xedad50bfa79d2401
sd x10, 32(x9)
li x10, 0xa04cdc09ff14a76
sd x10, 40(x9)
li x10, 0xc7c6eea348de58d4
sd x10, 48(x9)
li x10, 0xf233deb1524cfe85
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
fence.i
mulhu x15, x16, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x20, 1741
c.addw x14, x13
fcvt.lu.d x18, f18, rup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulw x13, x18, x20
li x2, 2415919063
c.swsp x16, 0(sp)
fdiv.d f18, f15, f15, dyn
csrrs x13, fflags, x0
fence.i
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 3(x10)
csrrs x15, fflags, x0
fmadd.d f17, f18, f19, f20, dyn
csrrs x14, fflags, x0
c.subw x15, x15
froundnx.s f18, f19, rtz
csrrs x18, fflags, x0
and x20, x13, x17
c.lui x16, 0xfffe6
froundnx.d f16, f16, rmm
csrrs x20, fflags, x0
fcvt.l.d x13, f20, dyn
csrrs x15, fflags, x0
sll x17, x17, x16
fcvt.s.d f20, f20, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sltu x13, x18, x19
fence.i
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3824913073 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3717550953 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x20, x20, x18
div x20, x18, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2516877123551589044
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x13, cycle, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, -18
li x20, 0 # SDModel boundary_value: integer boundary operand
andi x20, x20, -957
flt.s x15, f20, f20
csrrs x18, fflags, x0
fcvt.s.lu f19, x16, rne
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x16, x17
divu x16, x18, x15
csrrwi x17, mtval2, 28
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 36
fcvt.l.s x13, f15, rup
csrrs x20, fflags, x0
fcvt.wu.s x19, f19, rmm
csrrs x13, fflags, x0
divuw x15, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x18, rup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mul x19, x13, x18
slliw x14, x19, 28
c.li x14, 24
c.nop
fli.d f17, 2.0
csrrs x18, fflags, x0
c.sub x15, x14
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f17, f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fclass.s x19, f13
csrrs x18, fflags, x0
fcvt.l.d x19, f16, dyn
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x18, x15, x13
c.ebreak
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srli x17, x14, 49
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srai x15, x14, 54
fminm.d f16, f15, f17
csrrs x20, fflags, x0
fcvt.w.s x19, f14, dyn
csrrs x16, fflags, x0
fmadd.d f16, f13, f14, f15, dyn
csrrs x18, fflags, x0
c.add x20, x19
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x12)
fsgnj.s f17, f15, f16
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919051
fld f18, 0(x9)
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x16, -25
csrrwi x16, dscratch0, 31
fence.i
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x9)
divu x13, x18, x15
li x9, 2415919049
lb x19, 11(x9)
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x20, x18
remu x19, x16, x13
fence.i
fcvt.d.s f15, f16
csrrs x16, fflags, x0
rem x17, x17, x19
c.sub x15, x13
mulhu x13, x16, x15
fmsub.s f20, f13, f17, f19, rtz
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x17, f15, f20
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f15, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0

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