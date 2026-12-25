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
li x13, 0xc2b52fc4d28bcbc2
li x14, 0xff50a68278933ba7
li x15, 0xf33917a381682550
li x16, 0xada7f592ea3487ae
li x17, 0xb55da78fb5e56755
li x18, 0xbbf8869e02ee5488
li x19, 0x238d4a396252f04c
li x20, 0x9784b90f1af3f310
li x8, 0x1258bf2aee82fe47
fmv.d.x f13, x8
li x8, 0xa6a0d81815b4433c
fmv.d.x f14, x8
li x8, 0x55ed3c8207aa8010
fmv.d.x f15, x8
li x8, 0xb0688e9d3df700ec
fmv.d.x f16, x8
li x8, 0x4b7666ab9bb248b1
fmv.d.x f17, x8
li x8, 0xd02b326f3f166ca0
fmv.d.x f18, x8
li x8, 0x9d6a9a7419496140
fmv.d.x f19, x8
li x8, 0xf80ad89f9c09b0fe
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8f7333a194aba64e
sd x10, 0(x9)
li x10, 0x8e67466ed8b93d76
sd x10, 8(x9)
li x10, 0x36f12ae34a31129d
sd x10, 16(x9)
li x10, 0x1017e0663a189520
sd x10, 24(x9)
li x10, 0x6885beb16b89ad24
sd x10, 32(x9)
li x10, 0xe73e4fbc8361f7a1
sd x10, 40(x9)
li x10, 0x6cc152ea4dfc4028
sd x10, 48(x9)
li x10, 0xf33a1cf50a6d8d89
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
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x17
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x13, dyn
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 9
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8621352155566289625 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3877702325163352666 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f13, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f14, f19, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919062
sh x17, 6(x12)
li x8, 2415919045
ld x17, 6(x8)
subw x18, x19, x13
or x17, x17, x14
fmv.x.w x15, f18
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x17, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x14
csrrwi x14, mtval2, 1
c.mv x17, x17
feq.s x20, f20, f17
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sra x16, x15, x17
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f17, f20, f17
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x14, x18, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x13, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x19, x18, x17
fcvt.lu.d x13, f16, rne
csrrs x19, fflags, x0
fence.i
fcvt.w.s x19, f15, dyn
csrrs x13, fflags, x0
fmul.d f16, f18, f17, dyn
csrrs x19, fflags, x0
mulh x14, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2415919059
sh x17, 16(x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x15, rdn
csrrs x13, fflags, x0
fence.i
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x20
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 13(x9)
fence.i
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 3(x10)
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x14, x13, x19
fence.i
fence.i
c.and x14, x14
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x19, x20, x16
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 15(x11)
csrrs x14, fflags, x0
fcvt.l.d x20, f15, rdn
csrrs x20, fflags, x0
fmax.d f20, f16, f15
csrrs x19, fflags, x0
remu x20, x19, x14
fminm.d f20, f16, f15
csrrs x16, fflags, x0
srl x16, x14, x18
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x16, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f17, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.lu f20, x14, dyn
csrrs x13, fflags, x0
li x11, 2415919065
c.sd x13, 16(x11)
froundnx.s f13, f16, dyn
csrrs x16, fflags, x0
fnmsub.s f20, f15, f14, f14, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x16, x14
li x11, 2415919036
lb x14, 13(x11)
fence.i
fmin.d f15, f20, f20
csrrs x14, fflags, x0
fsgnj.s f14, f13, f16
csrrs x18, fflags, x0
csrrwi x17, mcause, 19
li x8, 2415919049
sb x20, 6(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f18, f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 471400750 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4076532877 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f13, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.w f14, x20, rdn
csrrs x19, fflags, x0
c.addiw x14, 14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x14, 29
li x8, 2415919060
c.lw x15, 0(x8)
fli.s f15, 128.0
csrrs x19, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x20, -5
fcvt.wu.d x19, f13, rtz
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x15
csrrs x16, fflags, x0
xor x15, x17, x14
fcvt.lu.s x14, f14, dyn
csrrs x17, fflags, x0
li x12, 2415919047
lhu x20, 13(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
srlw x20, x17, x14
fltq.s x15, f19, f15
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand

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