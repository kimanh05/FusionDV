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
li x13, 0xe782fc3287c958a2
li x14, 0xe0925a850b203bf2
li x15, 0xc4fb1664185d4c27
li x16, 0xf764e709edc0cb92
li x17, 0x68628f3fb816c69e
li x18, 0x80839ef9f2598db6
li x19, 0xdac1cd1774ca7c2c
li x20, 0x7db6c2e6a68fd2f2
li x8, 0x5e450ee44ebc28e9
fmv.d.x f13, x8
li x8, 0xbe471b59051647b9
fmv.d.x f14, x8
li x8, 0xeff48d88e5264a55
fmv.d.x f15, x8
li x8, 0x5931c667e1693695
fmv.d.x f16, x8
li x8, 0xbded5329822f338c
fmv.d.x f17, x8
li x8, 0xe5f965d5247a7a36
fmv.d.x f18, x8
li x8, 0x75da79c385757f3f
fmv.d.x f19, x8
li x8, 0xf3710552c192c941
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa20365a91e5c0174
sd x10, 0(x9)
li x10, 0x467a20671addfe38
sd x10, 8(x9)
li x10, 0x7c237824e9b9fede
sd x10, 16(x9)
li x10, 0x9c89c3f6cdff230d
sd x10, 24(x9)
li x10, 0xab8d6ca783e62acc
sd x10, 32(x9)
li x10, 0xb6827da027cac6f0
sd x10, 40(x9)
li x10, 0xefeccf4188b756e
sd x10, 48(x9)
li x10, 0x3b0674bc43ea51af
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x18, 0 # SDModel boundary_value: integer boundary operand
slti x18, x18, 172
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x15, x14, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 0(x11)
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f13, f17, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f17, f18, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
addw x17, x14, x18
remuw x14, x18, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x16, x20
fcvt.d.s f19, f16
csrrs x13, fflags, x0
andi x16, x18, 466
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fcvt.s.wu f20, x20, dyn
csrrs x13, fflags, x0
lui x17, 20480
srliw x13, x15, 28
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 9(x9)
li x10, 2415919046
c.ld x15, 16(x10)
rem x17, x19, x13
fence.i
fmsub.s f15, f15, f18, f19, dyn
csrrs x14, fflags, x0
csrrsi x18, time, 22
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 0(x8)
feq.d x13, f19, f16
csrrs x19, fflags, x0
fcvt.s.w f14, x20, rne
csrrs x14, fflags, x0
fsub.s f14, f16, f15, dyn
csrrs x17, fflags, x0
c.lui x15, 0x10
fltq.s x19, f19, f20
csrrs x18, fflags, x0
c.ebreak
li x18, -7983409021718089477
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x19, time, x18
fsgnjx.s f19, f16, f19
csrrs x18, fflags, x0
mulw x14, x20, x17
fence.i
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 14(x10)
csrrs x19, fflags, x0
fminm.s f15, f18, f18
csrrs x20, fflags, x0
c.nop
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x14, fflags, x0
c.lui x17, 0x6
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4983521602406534082 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -611070593794478917 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f19, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fclass.s x18, f15
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x10)
fsgnjn.d f14, f13, f13
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 19
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x13
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x19
remw x13, x18, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, dyn
csrrs x14, fflags, x0
fcvt.w.d x16, f16, dyn
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x18, x17
fround.s f15, f13, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.s x20, f15, rne
csrrs x20, fflags, x0
li x12, 2415919038
fsd f20, 8(x12)
csrrs x16, fflags, x0
c.subw x13, x14
csrrci x13, cycle, 14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
remuw x16, x16, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
xori x15, x14, -469
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x10)
fence w, irw
fence.i
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x13, x15
fence.i
fence.i
fmv.x.w x16, f19
csrrs x14, fflags, x0
fmul.s f17, f16, f14, dyn
csrrs x16, fflags, x0
srliw x18, x20, 8
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x18, x16, x13
addiw x20, x15, 1490
fsgnjn.d f15, f20, f20
csrrs x18, fflags, x0
fence.i
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x20, x19
c.slli x18, 6
csrrwi x18, fcsr, 0
fdiv.s f15, f20, f19, rdn
csrrs x18, fflags, x0
li x2, 2415919064
c.ldsp x18, 8(sp)
div x14, x17, x19
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x20
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x14, 21
li x10, 2415919063
sh x14, 9(x10)
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 9(x12)
rem x15, x16, x15
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x17, x15
li x11, 2415919055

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