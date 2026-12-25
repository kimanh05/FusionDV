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
li x13, 0xbced0ceef2e127e4
li x14, 0x59b3704a239a91f7
li x15, 0xcd4b290bd8771016
li x16, 0xc44ce352b98b457b
li x17, 0xdec5ba8c4c60ac2e
li x18, 0x2afa850164c6cde4
li x19, 0x14991b8a0fd1fbe
li x20, 0xb86ee8dc19ec08ad
li x8, 0x82d3ca6e0ab91912
fmv.d.x f13, x8
li x8, 0xbf8579e14972eb9f
fmv.d.x f14, x8
li x8, 0x32c0718a2d42722
fmv.d.x f15, x8
li x8, 0x7058a12c272fa408
fmv.d.x f16, x8
li x8, 0x25f12d27f4f5a1ed
fmv.d.x f17, x8
li x8, 0x69a7591326edc8bf
fmv.d.x f18, x8
li x8, 0x6136c1c37cf0c8a4
fmv.d.x f19, x8
li x8, 0xe9e292666feb5aa6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x285319734aa6225a
sd x10, 0(x9)
li x10, 0x87291e0c6b7295e9
sd x10, 8(x9)
li x10, 0x6033cdf8162d740f
sd x10, 16(x9)
li x10, 0x409b77e95d213331
sd x10, 24(x9)
li x10, 0x9a17219975d6fed2
sd x10, 32(x9)
li x10, 0x8a98bc0898115774
sd x10, 40(x9)
li x10, 0xef88c2546deb2f10
sd x10, 48(x9)
li x10, 0xc5361da20483cccd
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
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919057
fsd f19, 4(x11)
csrrs x17, fflags, x0
li x11, 2415919052
c.sd x14, 0(x11)
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x20, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f14, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.wu f20, x20, rmm
csrrs x15, fflags, x0
srl x17, x13, x13
addi x20, x20, -1842
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sll x13, x18, x19
li x11, 2415919054
lwu x20, 15(x11)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x8)
fnmadd.s f16, f16, f16, f18, dyn
csrrs x16, fflags, x0
fsgnjn.d f19, f17, f16
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x18, x15, 4
c.nop
c.add x16, x15
fence.i
mulhu x19, x15, x19
mulhsu x17, x16, x17
fsgnj.d f13, f19, f19
csrrs x13, fflags, x0
c.add x16, x13
fdiv.d f13, f20, f16, rup
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x19, x16
fence.i
fmax.d f20, f19, f19
csrrs x20, fflags, x0
fence.i
c.addw x15, x13
c.ebreak
c.addw x14, x14
fmv.x.w x14, f16
csrrs x19, fflags, x0
mulh x15, x19, x18
c.mv x20, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.w f20, x18, rdn
csrrs x16, fflags, x0
fence.i
add x18, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x20, instret, 11
fcvt.d.lu f18, x18, dyn
csrrs x18, fflags, x0
fli.s f20, 65536.0
csrrs x18, fflags, x0
fmaxm.s f17, f15, f13
csrrs x17, fflags, x0
fnmsub.s f13, f13, f17, f18, rdn
csrrs x18, fflags, x0
remu x20, x16, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f16, f17, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i
fcvt.w.d x20, f20, dyn
csrrs x14, fflags, x0
csrrwi x14, time, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919035
lb x18, 6(x8)
fmv.x.w x18, f19
csrrs x19, fflags, x0
addw x15, x16, x20
fence.i
li x2, 2415919054
c.ldsp x14, 16(sp)
csrrci x18, dscratch1, 0
fmsub.d f18, f15, f16, f17, rne
csrrs x16, fflags, x0
csrrci x20, frm, 17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.l f19, x17, rmm
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 3
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x18, mcause, x18
fcvt.d.s f15, f17
csrrs x19, fflags, x0
fsgnjx.s f14, f13, f14
csrrs x14, fflags, x0
fcvt.d.s f19, f13
csrrs x18, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x20, x18
fcvt.s.d f20, f15, rup
csrrs x14, fflags, x0
fleq.d x19, f15, f13
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x17
fmsub.s f13, f15, f19, f13, rdn
csrrs x17, fflags, x0
fnmsub.s f19, f15, f17, f20, rdn
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, 1
fcvt.lu.d x13, f16, dyn
csrrs x17, fflags, x0
c.li x18, 13
divw x19, x14, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x15, x17, x14
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x16, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x18, x15, 1790
fence.i
srai x18, x17, 61
li x19, -1 # SDModel boundary_value: integer boundary operand
srli x13, x19, 21
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x9)
fmadd.s f13, f16, f19, f19, rne
csrrs x20, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addi x14, 9
li x14, -5303212718730177452
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrs x19, mtval, x14
fli.d f19, 0x1.0p-7
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0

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