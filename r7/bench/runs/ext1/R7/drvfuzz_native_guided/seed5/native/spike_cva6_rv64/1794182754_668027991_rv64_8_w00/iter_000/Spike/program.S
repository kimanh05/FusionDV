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
li x13, 0xe3ed057007b63c0e
li x14, 0x255258c170f09f91
li x15, 0x2c3a05b57c1ee70d
li x16, 0x185c59d0c9245f72
li x17, 0xc670bac89ab9631d
li x18, 0x488d5a0522059734
li x19, 0x5115589bb929e5b9
li x20, 0x3d2bb8ab5c5bead
li x8, 0x4771c10a6e509557
fmv.d.x f13, x8
li x8, 0x5f40d0f13be5922a
fmv.d.x f14, x8
li x8, 0xd96cfce21c2ba5d1
fmv.d.x f15, x8
li x8, 0x362585ab3974e9bb
fmv.d.x f16, x8
li x8, 0x61b6674a91c1c3b5
fmv.d.x f17, x8
li x8, 0x9285133738eb905b
fmv.d.x f18, x8
li x8, 0x8aa663bfa6aabc6b
fmv.d.x f19, x8
li x8, 0x7b2fb0c7a0f45fbb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5d1ee6c2293d3765
sd x10, 0(x9)
li x10, 0x9da1680322e20a04
sd x10, 8(x9)
li x10, 0x78f13da26efb6658
sd x10, 16(x9)
li x10, 0xc9a0218eec692286
sd x10, 24(x9)
li x10, 0xd6f8fb0cb511bac3
sd x10, 32(x9)
li x10, 0x961cff039186ae57
sd x10, 40(x9)
li x10, 0x3f5642d1979b60e6
sd x10, 48(x9)
li x10, 0xa91056985f9568dd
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
mulw x19, x17, x19
fnmadd.s f19, f15, f19, f16, rdn
csrrs x13, fflags, x0
c.lui x16, 0x6
mulhsu x16, x18, x20
remuw x15, x15, x16
srl x17, x16, x19
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 1(x10)
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x18, 324
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrci x20, time, 7
remw x17, x17, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x15, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, rmm
csrrs x13, fflags, x0
fminm.s f15, f18, f13
csrrs x16, fflags, x0
srl x17, x18, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x13, x18
slt x16, x17, x13
fence.i
fmadd.d f20, f20, f17, f17, rne
csrrs x17, fflags, x0
fmin.d f14, f19, f15
csrrs x17, fflags, x0
fcvt.s.w f17, x20, dyn
csrrs x16, fflags, x0
divuw x17, x14, x18
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 0(sp)
fsgnj.d f14, f16, f16
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slt x18, x20, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srli x19, x18, 45
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remu x14, x15, x19
li x19, 7465053668225386448
csrrs x20, dpc, x19
fence.i
li x12, 2415919070
lw x13, 4(x12)
div x15, x20, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -29
li x2, 2415919052
c.ldsp x18, 16(sp)
fcvt.d.l f20, x19, rup
csrrs x17, fflags, x0
addw x18, x14, x18
li x9, 2415919038
flw f19, 13(x9)
csrrs x14, fflags, x0
fmaxm.d f14, f14, f14
csrrs x18, fflags, x0
fli.d f15, 32768.0
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919048
ld x20, 4(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f15, f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033
lhu x16, 3(x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x20, -238
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x16
csrrs x13, fflags, x0
c.li x17, 11
li x20, 136
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x20, fcsr, x20
divu x16, x20, x15
fmaxm.s f18, f17, f14
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
flt.s x19, f15, f16
csrrs x16, fflags, x0
li x11, 2415919066
sh x14, 16(x11)
fmul.d f20, f13, f14, rtz
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 27
c.andi x13, -5
li x11, 2415919067
c.sd x14, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 9(x12)
csrrs x15, fflags, x0
fcvt.s.wu f18, x13, rmm
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 17
li x10, 2415919039
fsd f19, 13(x10)
csrrs x16, fflags, x0
c.nop
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x15, 18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x15
fcvt.lu.s x16, f17, rdn
csrrs x17, fflags, x0
fcvt.l.s x15, f15, rmm
csrrs x19, fflags, x0
fence.i
c.or x13, x14
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x17, x19, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x13, x17, x13
fence.i
sra x13, x17, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x14, x17, x13
fence.i
fcvt.d.wu f17, x15
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.s f15, f14, f13, f13, rne
csrrs x20, fflags, x0
fminm.d f18, f13, f15
csrrs x13, fflags, x0
fcvt.d.wu f17, x14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fcvt.w.d x16, f15, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0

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