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
li x13, 0x46dd4cfd56b231c
li x14, 0xfb2b20e90d2b2578
li x15, 0x2747ba9044bea22b
li x16, 0x65ea0811773f92a0
li x17, 0xe4dd63e9853bef78
li x18, 0x9dae35e22b9eaae0
li x19, 0x53cb3190306de026
li x20, 0x142b4f6fbfd5bd82
li x8, 0xde69fa4881e118c
fmv.d.x f13, x8
li x8, 0xe2b5f3b702b0ae59
fmv.d.x f14, x8
li x8, 0xd1a508fa22675c2c
fmv.d.x f15, x8
li x8, 0xa1b5e80a2ad55f01
fmv.d.x f16, x8
li x8, 0x91858273aeeda5a6
fmv.d.x f17, x8
li x8, 0xfdcdef079bd77b79
fmv.d.x f18, x8
li x8, 0xe11b9a2891ac6d
fmv.d.x f19, x8
li x8, 0xb7239e08ada9a0f1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd1e7980de3b529d9
sd x10, 0(x9)
li x10, 0x9a82f4030bb8f969
sd x10, 8(x9)
li x10, 0xc3b74a4439088f0c
sd x10, 16(x9)
li x10, 0x22a665977d9208d1
sd x10, 24(x9)
li x10, 0x42f45a2fab3a4a15
sd x10, 32(x9)
li x10, 0x2749ec625e754f59
sd x10, 40(x9)
li x10, 0x1431cd43be052265
sd x10, 48(x9)
li x10, 0xacd51d9a59ebbd3f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
c.slli x15, 32
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x19, x20
mulhsu x20, x18, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
feq.s x15, f13, f14
csrrs x19, fflags, x0
slliw x15, x17, 6
fence.i
fcvt.wu.d x20, f19, dyn
csrrs x17, fflags, x0
c.sub x15, x15
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 41
fli.d f13, 0.875
csrrs x16, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x13, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, rne
csrrs x18, fflags, x0
mulw x18, x18, x16
fcvt.s.lu f13, x16, rne
csrrs x14, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x17, x19, 29
li x13, 1 # SDModel boundary_value: integer boundary operand
mul x14, x13, x14
fminm.d f16, f13, f19
csrrs x17, fflags, x0
li x8, 2415919063
c.ld x14, 8(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srai x19, x18, 55
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x17, -11
c.subw x15, x14
remuw x18, x19, x19
fmadd.d f19, f13, f14, f15, rup
csrrs x15, fflags, x0
remuw x14, x13, x18
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x13
csrrwi x19, dcsr, 20
sllw x14, x18, x16
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f20, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032
lhu x14, 15(x8)
fcvt.d.w f15, x17
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x19, x18, x15
fli.s f16, 1.25
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.add x19, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x15, x13, x15
remw x17, x18, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4086659023 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4289432935 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f13, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x17, 143360
c.andi x15, -24
fence.i
c.xor x15, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x19, x15, x18
li x18, 7309212700238460493
csrrc x14, dscratch0, x18
fsgnjn.s f16, f13, f15
csrrs x18, fflags, x0
fcvt.s.l f13, x19, rup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x18, x20, x15
fmsub.d f17, f15, f20, f15, rup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f20, f19, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.d x16, f19
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x20, x17, 1529
fsgnjn.s f14, f18, f14
csrrs x14, fflags, x0
sraw x19, x16, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 0(x10)
csrrs x16, fflags, x0
fnmadd.d f20, f17, f14, f13, rtz
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x20, x16, x16
flt.s x18, f13, f18
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x20
fmadd.s f16, f20, f20, f20, rdn
csrrs x17, fflags, x0
c.andi x14, 25
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -325660325700698966 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f14, f19, f19
csrrs x20, fflags, x0
fmul.s f19, f16, f19, rtz
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x17, rmm
csrrs x13, fflags, x0
fsgnjx.d f16, f15, f17
csrrs x13, fflags, x0
remw x16, x14, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srl x14, x18, x13
c.addiw x19, -24
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.xor x15, x14
mul x18, x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8958355435867884707 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -2364566694150499176 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f14, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f18, f19, f19
csrrs x20, fflags, x0
subw x16, x17, x14
fmsub.d f16, f17, f17, f13, rmm
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x14, rmm
csrrs x13, fflags, x0
li x9, 2415919033
c.ld x15, 0(x9)
fnmsub.d f13, f20, f18, f13, rmm
csrrs x20, fflags, x0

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