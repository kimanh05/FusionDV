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
li x13, 0x8622ea0531eede6
li x14, 0x76662d41c1ace8b8
li x15, 0x7cd3f29d15724925
li x16, 0x4444f7bea21e4338
li x17, 0xc7501012d51b8d3b
li x18, 0xa2c9fe199c6e9b23
li x19, 0x6397d9bb3deeb91c
li x20, 0x970811cc9811ad55
li x8, 0x62d569906ad09ceb
fmv.d.x f13, x8
li x8, 0x7bf7e3eb71528466
fmv.d.x f14, x8
li x8, 0xe5c99c77c832ed45
fmv.d.x f15, x8
li x8, 0x372d481f6e3631b3
fmv.d.x f16, x8
li x8, 0xe1464cefa9071337
fmv.d.x f17, x8
li x8, 0xe57ac786a93d4b06
fmv.d.x f18, x8
li x8, 0x8147cbe688e7936a
fmv.d.x f19, x8
li x8, 0xfd6fd5176a1885ac
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8a442d9c3d9a720c
sd x10, 0(x9)
li x10, 0x8397347b1d490bd9
sd x10, 8(x9)
li x10, 0xb44965a8094b7c73
sd x10, 16(x9)
li x10, 0x1a9823ec7919a713
sd x10, 24(x9)
li x10, 0x725a11c695cb08c7
sd x10, 32(x9)
li x10, 0x851173bc66304be2
sd x10, 40(x9)
li x10, 0x7a0550599777fab0
sd x10, 48(x9)
li x10, 0xcb74464e1592a6f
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
fmin.d f16, f18, f14
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f20, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 13
fli.s f18, 3.0
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 43
fsqrt.s f14, f20, dyn
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f15, f17, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x20, x19, x15
divw x13, x18, x17
fence.i
csrrci x17, mcause, 30
mulhsu x19, x14, x17
fsgnj.d f15, f17, f14
csrrs x20, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x11)
rem x16, x13, x15
fsqrt.d f15, f13, dyn
csrrs x19, fflags, x0
c.slli x15, 21
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x18, 48
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x9)
fmsub.s f15, f15, f19, f14, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f18, f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919067
c.ld x13, 16(x8)
fmaxm.d f14, f18, f16
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
xori x14, x18, 1947
fcvt.s.lu f20, x19, rne
csrrs x13, fflags, x0
li x9, 2415919070
sd x14, 10(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f17, f18, f19, rup
csrrs x19, fflags, x0
fround.d f16, f14, rup
csrrs x19, fflags, x0
c.li x16, 22
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 1
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x10)
li x12, 2415919034
lhu x20, 14(x12)
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x20, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
xori x18, x20, -1708
sltiu x14, x20, -1842
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.d f19, f13, f17, f17, rup
csrrs x20, fflags, x0
div x17, x20, x19
remw x13, x17, x16
fcvt.d.l f14, x20, rup
csrrs x18, fflags, x0
c.sub x15, x14
fnmsub.s f14, f13, f16, f16, rup
csrrs x16, fflags, x0
addi x14, x18, 187
fence.i
fsgnj.s f16, f15, f20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x20, x17, x19
div x20, x15, x16
fence.i
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 3(x10)
fmin.s f19, f16, f16
csrrs x17, fflags, x0
li x9, 2415919055
c.ld x14, 8(x9)
fence.i
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x16, x14
fcvt.s.lu f17, x18, rmm
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f17, f16, f14, f16, rup
csrrs x18, fflags, x0
fence.tso
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fmsub.d f19, f20, f14, f16, rne
csrrs x16, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f16, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x10)
fcvt.w.d x18, f16, rne
csrrs x14, fflags, x0
fsgnjn.s f19, f19, f16
csrrs x19, fflags, x0
fmv.d.x f20, x18
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mul x14, x19, x19
c.xor x13, x14
mulhu x19, x18, x19
fmv.x.w x13, f15
csrrs x13, fflags, x0
csrrci x13, frm, 20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3557705058 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1366776033 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f20, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1074274516
csrrw x18, dcsr, x18
and x16, x17, x19
fdiv.s f17, f19, f17, dyn
csrrs x17, fflags, x0
fli.s f20, 65536.0
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, rmm
csrrs x13, fflags, x0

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