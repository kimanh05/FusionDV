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
li x13, 0x541cd7233e098d6b
li x14, 0xee52660ef0346147
li x15, 0xce4c26a9d8bc5cbf
li x16, 0x11098521a8ac59ab
li x17, 0x14ecf4a0babe420a
li x18, 0x9f65a9e444b2d670
li x19, 0x707e4858cb17e2d6
li x20, 0xa087c3ce69d3a8e3
li x8, 0x250dff75bea5b3d1
fmv.d.x f13, x8
li x8, 0xf9878d2201872fef
fmv.d.x f14, x8
li x8, 0xaeebb3a3510de159
fmv.d.x f15, x8
li x8, 0xed961a8b960c4dc7
fmv.d.x f16, x8
li x8, 0x70b7e85e474686b3
fmv.d.x f17, x8
li x8, 0x232d7318cb18017a
fmv.d.x f18, x8
li x8, 0xbf1ea16d7e62bdc3
fmv.d.x f19, x8
li x8, 0x46d1a3977ed2ba0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9880014d98a6d7bf
sd x10, 0(x9)
li x10, 0xbe2518aa8ac5f7d4
sd x10, 8(x9)
li x10, 0x9c7e4cb1b40d71cc
sd x10, 16(x9)
li x10, 0xb6a4abb74197f399
sd x10, 24(x9)
li x10, 0x953e67c28c061b5
sd x10, 32(x9)
li x10, 0x8b0f87708ee6f122
sd x10, 40(x9)
li x10, 0x46dfd0240a72e2fb
sd x10, 48(x9)
li x10, 0xcb6d7ca086fd5340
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
fcvt.d.lu f17, x14, rne
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f14, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.mv x14, x20
divuw x15, x15, x17
fminm.d f18, f15, f13
csrrs x19, fflags, x0
fmax.s f14, f17, f18
csrrs x19, fflags, x0
divu x13, x17, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x17
fence.i
fmin.d f18, f20, f20
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x13, x19
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 5(x8)
csrrs x15, fflags, x0
fround.d f14, f17, rup
csrrs x19, fflags, x0
fcvt.s.d f17, f15, rtz
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sraiw x13, x17, 12
remw x20, x13, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
sra x16, x19, x20
li x9, 2415919033
fld f13, 6(x9)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
slt x18, x13, x16
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x13, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x19, x13
c.li x16, 24
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x15, dyn
csrrs x15, fflags, x0
c.ebreak
fence.i
fence.i
mul x19, x15, x18
slli x13, x17, 31
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2938623978 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919064
lhu x14, 2(x11)
li x15, -8170833211819229004
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x14, mscratch, x15
li x9, 2415919047
fld f16, 6(x9)
csrrs x20, fflags, x0
fsqrt.s f16, f16, rmm
csrrs x20, fflags, x0
fence.i
fence.i
fsgnj.s f17, f13, f20
csrrs x18, fflags, x0
subw x19, x13, x16
mulw x16, x19, x20
li x2, 2415919037
c.lwsp x20, 8(sp)
fmsub.s f19, f17, f18, f20, dyn
csrrs x16, fflags, x0
fltq.d x20, f16, f15
csrrs x18, fflags, x0
sub x20, x14, x20
fence.i
fminm.d f15, f19, f16
csrrs x13, fflags, x0
fsgnj.d f15, f16, f16
csrrs x20, fflags, x0
li x2, 2415919064
c.sdsp x13, 8(sp)
addi x13, x16, -1580
fminm.d f19, f15, f18
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
srl x20, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f16, f15, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919057
c.lwsp x14, 0(sp)
fence.i
addi x20, x19, -1191
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x19, x16, x14
fcvt.w.s x13, f19, rmm
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x17, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x16, x13, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, rdn
csrrs x19, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 16(x9)
fmax.s f20, f17, f17
csrrs x14, fflags, x0
c.xor x13, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x16, x20, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f14, f19, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.d f15, f16, f17, rmm
csrrs x19, fflags, x0
c.li x20, -1
remw x16, x19, x20
mulw x14, x20, x20
li x14, 150
csrrs x20, fcsr, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919062
lh x17, 7(x10)
fle.s x16, f16, f18
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x11)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, dyn
csrrs x15, fflags, x0
li x11, 2415919069
lwu x18, 12(x11)
fdiv.d f20, f15, f13, rup
csrrs x20, fflags, x0
fsgnjn.s f16, f18, f20
csrrs x15, fflags, x0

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