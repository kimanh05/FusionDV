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
li x13, 0x625e928478677b64
li x14, 0x110a768b704f0ab2
li x15, 0x6445fe294372722f
li x16, 0xce3ff045dd141654
li x17, 0xcdbdcb41b3bed682
li x18, 0xc8af9dc11498d150
li x19, 0x244edcb477653244
li x20, 0x17590456675e324c
li x8, 0x438b977df709db70
fmv.d.x f13, x8
li x8, 0x737ffe651d8e7990
fmv.d.x f14, x8
li x8, 0xc1ef2dbd2082a18c
fmv.d.x f15, x8
li x8, 0x6fa3c15f37f5a410
fmv.d.x f16, x8
li x8, 0xa1ff7024c74d976e
fmv.d.x f17, x8
li x8, 0x78fbd6b5e195a920
fmv.d.x f18, x8
li x8, 0xf5165c67f549c6d1
fmv.d.x f19, x8
li x8, 0x4a2db3d0a65347ee
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa078cdda62eb51c6
sd x10, 0(x9)
li x10, 0xdd169a3fb20bf728
sd x10, 8(x9)
li x10, 0xd223cdb197c25d8a
sd x10, 16(x9)
li x10, 0x1a9d47b8735f3d6f
sd x10, 24(x9)
li x10, 0x8b05f833284d1809
sd x10, 32(x9)
li x10, 0xabb35e09e255052e
sd x10, 40(x9)
li x10, 0x794863ccdeea139b
sd x10, 48(x9)
li x10, 0x7a16d55cfa3ea24b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
fmadd.s f16, f20, f20, f19, rne
csrrs x20, fflags, x0
li x11, 2415919033
c.ld x13, 16(x11)
sltiu x17, x17, -1204
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.d f13, f15, f13, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.w.x f13, x17
csrrs x13, fflags, x0
flt.d x18, f17, f20
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 48
fadd.s f17, f14, f18, dyn
csrrs x19, fflags, x0
li x2, 2415919057
c.ldsp x14, 0(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x13
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 8(x10)
fence.i
fsgnjx.d f18, f14, f15
csrrs x15, fflags, x0
fcvt.wu.d x18, f15, dyn
csrrs x16, fflags, x0
fence.i
addiw x14, x19, 335
fmin.d f18, f16, f14
csrrs x13, fflags, x0
srli x14, x14, 28
fence.i
c.srli x14, 24
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x20
fence.i
csrrsi x13, mscratch, 12
rem x14, x14, x16
fltq.d x13, f19, f15
csrrs x19, fflags, x0
c.srli x13, 5
c.srli x15, 4
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 8(x9)
c.li x13, -13
fcvt.d.wu f17, x16
csrrs x16, fflags, x0
fence.i
fence.i
fcvt.l.s x13, f17, dyn
csrrs x18, fflags, x0
li x8, 2415919072
lbu x13, 2(x8)
c.sub x13, x14
slliw x14, x16, 21
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x18
fmin.d f19, f14, f19
csrrs x14, fflags, x0
divuw x16, x17, x20
fmax.d f18, f18, f18
csrrs x20, fflags, x0
sub x17, x13, x19
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x15, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x15, 27
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x20, x13, x13
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x17, x15, x17
li x2, 2415919043
c.ldsp x15, 0(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f18, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x17, f16, f13
csrrs x17, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f20, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fnmsub.s f13, f20, f20, f18, dyn
csrrs x15, fflags, x0
mul x15, x16, x20
fsub.s f18, f15, f17, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1793965606 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 834486751 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f15, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrsi x14, mtval, 11
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 0(sp)
fminm.s f19, f19, f15
csrrs x19, fflags, x0
addiw x18, x16, 1013
li x10, 2415919072
sd x17, 0(x10)
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x14, x18
li x8, 2415919066
sd x18, 3(x8)
fmaxm.s f18, f18, f17
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.s f18, f20, f16
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x13, rtz
csrrs x15, fflags, x0
li x14, 7048319648015938146
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x20, dscratch1, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
addiw x14, x18, 1786
fsqrt.s f18, f17, rtz
csrrs x20, fflags, x0
fcvt.wu.s x18, f16, dyn
csrrs x14, fflags, x0
c.lui x15, 0x8
mulw x14, x16, x19
fcvt.d.l f18, x18, rdn
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
fence.i
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
slli x19, x16, 18
addi x17, x15, -179
fence.i
remw x19, x17, x19
fadd.s f16, f17, f17, rne
csrrs x18, fflags, x0
fround.d f16, f15, rup
csrrs x14, fflags, x0
fcvt.d.l f17, x14, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup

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