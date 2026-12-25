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
li x13, 0x29e575721c33378a
li x14, 0xc8bcff8c10e8b085
li x15, 0xaaadf538ef1b01
li x16, 0x6576a062644e212a
li x17, 0xe5b816a7efdc9a1
li x18, 0xcd0c58ae75bd24d0
li x19, 0x479a18674efd3adf
li x20, 0xbb42841c3484120c
li x8, 0x56c56c83db6cfe49
fmv.d.x f13, x8
li x8, 0xf5d935e7e3e76a2
fmv.d.x f14, x8
li x8, 0x4bc8065b3b25398a
fmv.d.x f15, x8
li x8, 0x1ef3218673361d9e
fmv.d.x f16, x8
li x8, 0x9b9eaced5da299ec
fmv.d.x f17, x8
li x8, 0x964bfe5d96307fe6
fmv.d.x f18, x8
li x8, 0x9a163a09557f2033
fmv.d.x f19, x8
li x8, 0x5066ab3f48a811db
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x681978e17727a436
sd x10, 0(x9)
li x10, 0xc175499bfa5dd3c8
sd x10, 8(x9)
li x10, 0xad1582f8a0a34300
sd x10, 16(x9)
li x10, 0xe2ca5495af5388ee
sd x10, 24(x9)
li x10, 0x9921453aebe91d1f
sd x10, 32(x9)
li x10, 0xd621df34adb32fa9
sd x10, 40(x9)
li x10, 0xd6d771c9479b8a38
sd x10, 48(x9)
li x10, 0x63569698567a380f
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
li x2, 2415919047
c.swsp x14, 0(sp)
fdiv.d f15, f15, f14, rup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.s f14, f20, f14, f19, rmm
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x13, x16
andi x14, x18, -1800
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 23
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 20
fmin.d f15, f15, f16
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x19, x18, x14
fmsub.d f14, f19, f18, f17, rup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divuw x19, x14, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 0(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -4612084295072649999 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4931450763763949357 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f16, f13, f19
csrrs x13, fflags, x0
fence.i
remuw x13, x15, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addi x20, x15, -1054
fsqrt.d f13, f20, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1359226769106992950 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2976795766606749520 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 3914686299060461272
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x14, time, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x8)
fcvt.wu.s x15, f19, dyn
csrrs x20, fflags, x0
fltq.s x18, f16, f16
csrrs x17, fflags, x0
srli x16, x18, 55
mulw x15, x18, x16
fcvt.d.w f19, x16
csrrs x16, fflags, x0
fnmsub.d f17, f13, f15, f19, dyn
csrrs x14, fflags, x0
fence.i
fcvt.lu.d x13, f16, dyn
csrrs x18, fflags, x0
fmv.w.x f17, x19
csrrs x16, fflags, x0
fle.d x18, f16, f16
csrrs x14, fflags, x0
fmadd.s f14, f19, f20, f16, rdn
csrrs x13, fflags, x0
c.andi x14, 2
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f13, f15, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f16, f13, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1321269686 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1813265395 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f19, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addi x17, 22
fcvtmod.w.d x16, f16, rtz
csrrs x14, fflags, x0
fltq.d x14, f15, f15
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 27
li x2, 2415919038
c.ldsp x16, 0(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addw x14, x15, x19
mulhu x17, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919059
c.sd x13, 0(x10)
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 11(x9)
csrrs x15, fflags, x0
fence.i
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x17, x19, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x16, cycle, 22
lui x16, 135168
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x14, x16
li x2, 2415919043
c.ldsp x20, 16(sp)
c.nop
fence.i
div x13, x20, x17
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 12(x8)
fsgnjn.d f13, f18, f17
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x15, x13
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x20, 59
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 6(x12)
csrrs x20, fflags, x0
fmul.s f18, f14, f16, dyn
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, dyn
csrrs x13, fflags, x0
fcvt.l.d x13, f19, rdn
csrrs x19, fflags, x0
srli x16, x13, 62
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 0(sp)
li x8, 2415919058
c.ld x14, 8(x8)
fmsub.s f14, f20, f15, f16, dyn
csrrs x18, fflags, x0
divuw x15, x20, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand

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