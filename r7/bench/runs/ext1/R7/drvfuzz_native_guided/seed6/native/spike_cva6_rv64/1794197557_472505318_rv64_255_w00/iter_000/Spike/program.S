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
li x13, 0xb00bedb519c506cb
li x14, 0xad1c94269048df56
li x15, 0x90039a74d732d117
li x16, 0x859a1ada8a2604c8
li x17, 0x7e1564f715674647
li x18, 0x9a54c3a79358293e
li x19, 0x4c4950ab5691f47f
li x20, 0xf74872ecfcca5db
li x8, 0x80af8e01ac3af581
fmv.d.x f13, x8
li x8, 0x8175b96660761755
fmv.d.x f14, x8
li x8, 0xdf0e190649a59180
fmv.d.x f15, x8
li x8, 0x722fce7f4992f2fd
fmv.d.x f16, x8
li x8, 0x702f361118216b6b
fmv.d.x f17, x8
li x8, 0xbd5c5423ce01c5a8
fmv.d.x f18, x8
li x8, 0x58aa58e8e6896443
fmv.d.x f19, x8
li x8, 0xeceb5bb6b91a6fc7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc7f735ded4ec4ea
sd x10, 0(x9)
li x10, 0x3872cf679cd25706
sd x10, 8(x9)
li x10, 0x2e6f8f605dc467c1
sd x10, 16(x9)
li x10, 0x5bc319b9b947fb9d
sd x10, 24(x9)
li x10, 0x742714416e5a2657
sd x10, 32(x9)
li x10, 0xb22a0c042808c51e
sd x10, 40(x9)
li x10, 0x3019ca70cd172842
sd x10, 48(x9)
li x10, 0x7bdd354a07e7c47f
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
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fence.i
divw x18, x13, x16
fcvt.d.l f13, x20, rup
csrrs x13, fflags, x0
fence.tso
fence.i
csrrci x17, fflags, 2
li x15, 1 # SDModel boundary_value: integer boundary operand
xori x14, x15, -368
fminm.s f13, f17, f16
csrrs x13, fflags, x0
c.srli x15, 46
csrrwi x15, dcsr, 28
fence.i
froundnx.d f13, f13, rtz
csrrs x19, fflags, x0
mulw x19, x14, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, rne
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x15
fmv.d.x f20, x14
csrrs x18, fflags, x0
fcvtmod.w.d x13, f20, rtz
csrrs x17, fflags, x0
fmaxm.d f20, f15, f16
csrrs x14, fflags, x0
c.lui x15, 0x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
feq.s x19, f13, f14
csrrs x19, fflags, x0
li x12, 2415919055
lw x17, 2(x12)
c.li x18, -28
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x8)
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 3(x8)
fcvt.l.d x16, f14, rtz
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x17
csrrs x14, fflags, x0
c.or x13, x14
fdiv.d f14, f20, f19, rne
csrrs x13, fflags, x0
mulhsu x16, x16, x13
mulhsu x13, x20, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fmaxm.d f17, f13, f15
csrrs x13, fflags, x0
fence.i
fsgnjn.s f13, f17, f16
csrrs x19, fflags, x0
fnmadd.d f17, f15, f17, f17, rtz
csrrs x14, fflags, x0
mulh x18, x13, x17
fnmadd.d f19, f17, f13, f15, dyn
csrrs x19, fflags, x0
li x14, 137
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrc x14, fcsr, x14
li x14, 11
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x17, fflags, x14
sllw x13, x15, x16
fmsub.s f14, f16, f16, f19, dyn
csrrs x16, fflags, x0
li x11, 2415919042
fsw f16, 15(x11)
csrrs x20, fflags, x0
flt.d x14, f13, f15
csrrs x16, fflags, x0
c.li x16, 24
mulhsu x18, x20, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x17, x14, 1618
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f17, f19, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi x14, 8
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x20, x13
fsub.d f18, f19, f16, rdn
csrrs x15, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsgnjn.s f16, f18, f16
csrrs x13, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 2(x8)
li x9, 2415919036
c.lw x14, 16(x9)
fleq.s x13, f19, f19
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x13, x15, 9
fsgnj.d f16, f20, f15
csrrs x13, fflags, x0
fcvt.s.l f16, x13, rtz
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x13
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.slli x19, 61
rem x19, x15, x18
flt.s x20, f20, f20
csrrs x14, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 6(x12)
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x16, x18
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sltiu x14, x17, -290
fmadd.s f14, f20, f20, f15, rup
csrrs x18, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x15, -18
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x13
sraiw x15, x17, 21
fence.i
ori x17, x18, 936
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x18, rup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slli x16, x20, 53
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 5982569368524860796 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4913092308702985286 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f20, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f18, 4.0
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f20, f16, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fround.s f18, f18, dyn
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x16
c.srli x13, 20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -7434391839534328565 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -7483630710585447644 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup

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