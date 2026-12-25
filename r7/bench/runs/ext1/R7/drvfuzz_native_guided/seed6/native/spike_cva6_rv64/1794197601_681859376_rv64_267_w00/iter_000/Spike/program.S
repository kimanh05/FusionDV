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
li x13, 0x694e93bcfa145733
li x14, 0xa5ed58ca7bd8509
li x15, 0xf8ac601c142193f2
li x16, 0x69892c4fa728c68b
li x17, 0x6d937917b1d1646d
li x18, 0x86a00dbdb1a1d091
li x19, 0xac47aa453f41c93e
li x20, 0x111e3dbabd3837eb
li x8, 0xe875f685dac0b78c
fmv.d.x f13, x8
li x8, 0x5a8f84baefdd6887
fmv.d.x f14, x8
li x8, 0x2a5ba1e84267f2a5
fmv.d.x f15, x8
li x8, 0x76c731455dbe7c91
fmv.d.x f16, x8
li x8, 0xdcd63e21f9958a19
fmv.d.x f17, x8
li x8, 0x11b1038b3aa361ec
fmv.d.x f18, x8
li x8, 0xd15676e3c9826d97
fmv.d.x f19, x8
li x8, 0x8b67bbc4cc385146
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdd3723f885d61d76
sd x10, 0(x9)
li x10, 0xc16d9934bf2bb326
sd x10, 8(x9)
li x10, 0xb87f9f25d2dcf9b0
sd x10, 16(x9)
li x10, 0xe81b2983607c1be6
sd x10, 24(x9)
li x10, 0xa752ce701d247013
sd x10, 32(x9)
li x10, 0x8f277ea1b5bfa7ff
sd x10, 40(x9)
li x10, 0x64755d9296010700
sd x10, 48(x9)
li x10, 0xfc27217ab93e897f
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
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 39
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x19, x19, x13
c.li x18, 20
fmax.d f15, f20, f17
csrrs x14, fflags, x0
fsgnjx.d f16, f15, f14
csrrs x18, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 6(x8)
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 13(x8)
sra x16, x14, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x19, x20, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, -1739
li x10, 2415919036
c.sd x14, 8(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x16
fcvt.s.l f19, x19, rdn
csrrs x19, fflags, x0
li x11, 2415919066
c.ld x15, 16(x11)
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x15, x19
divuw x20, x18, x14
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
addi x20, x18, -427
feq.d x16, f13, f20
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f19, f13, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi x13, -27
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x20, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f17, f18, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x13, x16
li x8, 2415919049
c.lw x14, 0(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
and x13, x16, x18
fence.i
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 3(x9)
remu x20, x15, x14
fence.i
li x20, -1850409793949379884
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x20, time, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x19, x16, x20
remw x19, x15, x19
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrci x16, mtval, 2
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x18
feq.s x19, f14, f20
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x17, x18
c.addi x16, -22
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x20
csrrs x18, fflags, x0
fmax.d f17, f20, f14
csrrs x20, fflags, x0
c.lui x19, 0xf
li x12, 2415919059
flw f18, 4(x12)
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x13, rne
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.d f15, f13, f13, rdn
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, rne
csrrs x17, fflags, x0
li x10, 2415919049
flw f19, 10(x10)
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 1(x11)
fcvt.d.s f18, f14
csrrs x20, fflags, x0
fli.d f14, 16.0
csrrs x18, fflags, x0
c.addiw x15, 21
fence.i
fsqrt.d f17, f20, rtz
csrrs x20, fflags, x0
fsgnjx.d f17, f17, f20
csrrs x19, fflags, x0
divu x16, x17, x18
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x8)
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 8(sp)
csrrwi x16, mtval2, 20
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x18, rtz
csrrs x18, fflags, x0
fsub.d f13, f14, f14, rup
csrrs x15, fflags, x0
srli x13, x14, 47
fence.i
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f13, f17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.s f16, f13, f17, f17, rtz
csrrs x14, fflags, x0
fence.i
fcvt.s.l f20, x14, rne
csrrs x16, fflags, x0
fli.s f14, 16.0
csrrs x18, fflags, x0
fcvt.s.l f13, x15, rup
csrrs x19, fflags, x0
fltq.s x15, f17, f18
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x14, x16, x14
sub x14, x16, x20
fcvt.wu.s x20, f16, rne
csrrs x18, fflags, x0
fleq.d x19, f19, f15
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand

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