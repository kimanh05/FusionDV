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
li x13, 0x2b9add56a85e59a1
li x14, 0xdc9c0953c2d2f390
li x15, 0xbe7771c62e2c4b8
li x16, 0x5065e66f86793590
li x17, 0xe9f852fab9351cdd
li x18, 0xd97245fad0ef23bd
li x19, 0x57e1449ee2af483a
li x20, 0x7d604f5a2821ec23
li x8, 0x5f5871497966235
fmv.d.x f13, x8
li x8, 0xb6c6860194284fd9
fmv.d.x f14, x8
li x8, 0x1f390c34cc1bfa83
fmv.d.x f15, x8
li x8, 0x5d84444f00bfcffc
fmv.d.x f16, x8
li x8, 0xcdd54cc1975bbd31
fmv.d.x f17, x8
li x8, 0x50764ab14d0aa94f
fmv.d.x f18, x8
li x8, 0x6f729266f1f12593
fmv.d.x f19, x8
li x8, 0x554bab2c42c5c563
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd00bce4f71e50851
sd x10, 0(x9)
li x10, 0x84bafdcc8e4ec39
sd x10, 8(x9)
li x10, 0x5866e73915dcb8f7
sd x10, 16(x9)
li x10, 0x7386b88001a59f1d
sd x10, 24(x9)
li x10, 0x85a0a1b731d07b57
sd x10, 32(x9)
li x10, 0xbfb74bac9ec0c9a6
sd x10, 40(x9)
li x10, 0x271dfa7a2eeba433
sd x10, 48(x9)
li x10, 0x9083fe745e485c76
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
c.xor x14, x14
froundnx.d f13, f14, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x15
csrrs x16, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919051
c.sdsp x13, 0(sp)
or x20, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.d f16, f18, dyn
csrrs x14, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addi x17, 12
andi x14, x20, 956
srl x16, x15, x18
feq.d x20, f17, f17
csrrs x17, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x13, x19, 1
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x14, x15
sltu x20, x19, x20
fli.d f20, 0.75
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x17, x15, x19
li x16, 40
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrw x19, fcsr, x16
sltiu x17, x17, 1360
li x9, 2415919061
fsd f18, 4(x9)
csrrs x19, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
flt.d x20, f17, f17
csrrs x18, fflags, x0
fcvt.wu.d x19, f19, rtz
csrrs x19, fflags, x0
c.lui x14, 0x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srli x19, x19, 13
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x15, -14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.d f17, f18, dyn
csrrs x16, fflags, x0
fcvt.lu.d x16, f15, rtz
csrrs x18, fflags, x0
fmul.d f19, f15, f14, rup
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x15, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x14, fflags, x0
li x12, 2415919035
fsw f14, 14(x12)
csrrs x14, fflags, x0
fence.i
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f20, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x19, f14, f16
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
subw x16, x16, x16
fli.s f14, 0.3125
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x20
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x14, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x19, x20, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
ori x16, x18, 1725
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
fence.i
fmul.d f16, f18, f19, rdn
csrrs x19, fflags, x0
fmin.d f17, f14, f20
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x19, x19
li x12, 2415919057
fsw f17, 16(x12)
csrrs x20, fflags, x0
xori x13, x13, -754
fsgnjx.s f13, f14, f14
csrrs x14, fflags, x0
li x12, 2415919036
c.ld x14, 0(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
add x14, x14, x16
csrrsi x15, frm, 1
lui x18, 835584
li x13, 1 # SDModel boundary_value: integer boundary operand
xori x16, x13, -742
fsgnjx.s f19, f15, f15
csrrs x13, fflags, x0
fmul.s f19, f18, f18, rup
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x15, x15
fcvt.l.d x19, f14, rdn
csrrs x20, fflags, x0
divw x18, x16, x15
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x13, x18
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x20, x19
fcvt.s.l f16, x15, rmm
csrrs x17, fflags, x0
fence.i
fence.i
c.andi x14, -24
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x15, x14
feq.s x13, f18, f14
csrrs x17, fflags, x0
fli.s f17, 1.5
csrrs x13, fflags, x0
fence ow, ior
li x2, 2415919061
c.ldsp x16, 0(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli x17, x20, 46
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, rmm
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)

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