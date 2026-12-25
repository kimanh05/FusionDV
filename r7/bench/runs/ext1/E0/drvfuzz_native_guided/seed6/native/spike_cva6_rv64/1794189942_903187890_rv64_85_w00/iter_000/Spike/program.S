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
li x13, 0xb22abab5ea0b7c2a
li x14, 0xaa2eedd1d43d60a2
li x15, 0x79f8d5a37a19538d
li x16, 0xe3cf99ebe6563ffd
li x17, 0x869e0a4c6119112e
li x18, 0xf1dc961169b601
li x19, 0xdf7002d222f5f3b1
li x20, 0x84373d654257eba2
li x8, 0x59bfef38b8402c1
fmv.d.x f13, x8
li x8, 0x4af4a04c4867892a
fmv.d.x f14, x8
li x8, 0x2857a88da27e073f
fmv.d.x f15, x8
li x8, 0xaf0c222a4af4c43e
fmv.d.x f16, x8
li x8, 0x46bd803eea6659a9
fmv.d.x f17, x8
li x8, 0xaee08a36d7cb5841
fmv.d.x f18, x8
li x8, 0x858f9757fd5de562
fmv.d.x f19, x8
li x8, 0xb4127f08159db0ca
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x59acdd8b64f1bb4b
sd x10, 0(x9)
li x10, 0x203553767998fdb0
sd x10, 8(x9)
li x10, 0x935e4ff13d8fe3f1
sd x10, 16(x9)
li x10, 0x60a6045a68713ff9
sd x10, 24(x9)
li x10, 0xbadedf9625490a3d
sd x10, 32(x9)
li x10, 0xfd67faf0241f200e
sd x10, 40(x9)
li x10, 0x60bfbad20e298191
sd x10, 48(x9)
li x10, 0x71f83b7cd62a9e5f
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
li x14, 0 # SDModel boundary_value: integer boundary operand
andi x16, x14, -1893
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x20
csrrs x18, fflags, x0
fcvtmod.w.d x13, f14, rtz
csrrs x18, fflags, x0
fcvt.wu.s x17, f19, dyn
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
subw x14, x16, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x17, x15
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x16, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x14
fence.i
c.and x13, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fcvt.s.wu f20, x19, rup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x19, x19, 63
fence.i
fcvtmod.w.d x19, f14, rtz
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x18
csrrs x15, fflags, x0
fltq.d x20, f16, f18
csrrs x15, fflags, x0
li x2, 2415919041
c.ldsp x19, 8(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x20, x18, x19
fsub.s f19, f18, f20, rmm
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sra x19, x18, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x20, x16, x18
feq.d x15, f13, f16
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
xori x19, x13, 162
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x16, rmm
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x13, x17, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x20
c.lui x16, 0xf
slli x15, x13, 31
c.and x15, x15
divw x20, x15, x13
li x8, 2415919057
c.lw x15, 12(x8)
fmsub.s f13, f14, f16, f16, rup
csrrs x19, fflags, x0
c.li x18, 27
li x9, 2415919066
c.sd x15, 8(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 14(x8)
csrrs x14, fflags, x0
fltq.d x16, f19, f19
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x14, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x20, 6506703609939282433
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x20, mscratch, x20
divu x13, x19, x19
fence.i
c.addw x13, x14
fmv.w.x f14, x18
csrrs x18, fflags, x0
divu x18, x19, x13
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fmv.w.x f13, x19
csrrs x15, fflags, x0
fleq.s x20, f14, f16
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f16, f13, f19
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
feq.s x20, f19, f20
csrrs x16, fflags, x0
fdiv.s f20, f20, f19, rup
csrrs x18, fflags, x0
divuw x16, x15, x13
csrrsi x18, mtval2, 7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.d f19, f18, f15
csrrs x19, fflags, x0
fmaxm.d f20, f17, f15
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x17, fflags, x0
c.srli x14, 18
fence.i
srai x20, x20, 56
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x19, x19, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x18, x14, x14
li x18, 6565366662220913613
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x16, mtval2, x18
mul x13, x18, x17
fnmsub.s f13, f18, f13, f13, rmm
csrrs x16, fflags, x0
fmadd.d f15, f14, f14, f13, rne
csrrs x17, fflags, x0
remuw x17, x14, x18
fleq.s x19, f20, f13
csrrs x18, fflags, x0
slli x19, x17, 42
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -5314592910204836777 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -2489374699740900971 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.s f15, f20, f13
csrrs x19, fflags, x0
c.and x14, x15
fsub.d f13, f15, f19, rmm
csrrs x18, fflags, x0
fsgnj.d f16, f13, f14
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x14, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f17, rne # Post data-sensitive cleanup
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