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
li x13, 0x53cace90ed763d92
li x14, 0x5eb7500dab6468ba
li x15, 0xdbfe5eb9f812445e
li x16, 0xbbedf233af7196af
li x17, 0xdb8a88a037f6a494
li x18, 0x74e9fa9d7741b387
li x19, 0x81e9baab68b5f853
li x20, 0x29220218672569e4
li x8, 0x4c3f29a4991e789c
fmv.d.x f13, x8
li x8, 0x23f0da2e7cc5cdad
fmv.d.x f14, x8
li x8, 0x8680c7d268b0a737
fmv.d.x f15, x8
li x8, 0x2f91888f68fc7668
fmv.d.x f16, x8
li x8, 0x6139296d1d247bbc
fmv.d.x f17, x8
li x8, 0xa05d973a41390a96
fmv.d.x f18, x8
li x8, 0xe8b1363cdf365c70
fmv.d.x f19, x8
li x8, 0x1375ba15e255f222
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc85299e1b36525c
sd x10, 0(x9)
li x10, 0xcaff15489d39a5e7
sd x10, 8(x9)
li x10, 0x558562881f57bb2e
sd x10, 16(x9)
li x10, 0x70757dfc72439282
sd x10, 24(x9)
li x10, 0x83d85e3f66c43dd9
sd x10, 32(x9)
li x10, 0x407499ae6bf9dd7e
sd x10, 40(x9)
li x10, 0xf171e0acd9b943bf
sd x10, 48(x9)
li x10, 0x278ddccd33992aaf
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
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 5(x9)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x13, x14
mulhu x13, x18, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x18, rne
csrrs x14, fflags, x0
fcvt.wu.s x14, f19, rdn
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x15
divw x16, x16, x17
fdiv.d f14, f14, f13, rne
csrrs x16, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
xor x13, x14, x20
fence.i
fnmsub.d f13, f18, f18, f13, rmm
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x12)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
fmul.s f17, f16, f16, dyn
csrrs x13, fflags, x0
fence.i
sllw x20, x13, x19
fence.i
flt.s x18, f18, f15
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 19
fdiv.s f18, f16, f17, rdn
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x13, fflags, x0
fcvtmod.w.d x19, f17, rtz
csrrs x18, fflags, x0
fmax.d f19, f14, f16
csrrs x20, fflags, x0
csrrwi x20, cycle, 4
fcvt.d.l f19, x17, rne
csrrs x17, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 6(x8)
slliw x13, x18, 13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919052
sd x18, 11(x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 20
fsgnjx.s f16, f16, f20
csrrs x17, fflags, x0
fcvt.d.l f20, x18, dyn
csrrs x18, fflags, x0
fsgnjx.d f18, f15, f15
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 50
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x18, x13, 23
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919047
c.sd x15, 8(x10)
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x15
c.or x13, x13
c.lui x13, 0xfffe5
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
ori x16, x19, -197
fence.i
c.addw x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -740704968165342829 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2763153260688413610 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sra x20, x20, x13
fence.i
rem x14, x15, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x18, x20, x15
froundnx.d f13, f16, dyn
csrrs x14, fflags, x0
mulw x15, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f14, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x16
fence o, orw
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, dyn
csrrs x15, fflags, x0
fmin.d f17, f17, f19
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4170428703 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3719214799 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f17, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f18, f18, f13
csrrs x20, fflags, x0
fmul.d f20, f13, f14, rmm
csrrs x17, fflags, x0
divuw x16, x15, x14
fle.d x15, f14, f14
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
fminm.s f16, f20, f14
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.s x14, f18, rne
csrrs x19, fflags, x0
lui x17, 462848
addiw x16, x13, -878
fence.i
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x17, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x14
fmaxm.d f18, f14, f18
csrrs x13, fflags, x0
divw x20, x13, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 8(sp)
fmv.x.w x18, f18
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f13, f16, f17
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup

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