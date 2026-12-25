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
li x13, 0x49bc742205bb7dc5
li x14, 0x41bcc8fba738b03b
li x15, 0xe39f42cef1523ce4
li x16, 0x72e67920f7e438ee
li x17, 0x53799c682d6d7e10
li x18, 0xc2875feeeb911f25
li x19, 0x6badb3d0177195ff
li x20, 0x93f2938f86379e41
li x8, 0xd57a640f70e85cde
fmv.d.x f13, x8
li x8, 0xa4e15bd048700f80
fmv.d.x f14, x8
li x8, 0x4f9373dd3b653d37
fmv.d.x f15, x8
li x8, 0x4f3d8d9489f0e05a
fmv.d.x f16, x8
li x8, 0x3fd2ed5d475c62de
fmv.d.x f17, x8
li x8, 0x2506ee168ee63e4c
fmv.d.x f18, x8
li x8, 0x6405c207d0809617
fmv.d.x f19, x8
li x8, 0xc89d7d9424581053
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x636570115ba6b55f
sd x10, 0(x9)
li x10, 0xa44313ee56a6ea40
sd x10, 8(x9)
li x10, 0xbe46cd635e907455
sd x10, 16(x9)
li x10, 0xeaf6704091945e4d
sd x10, 24(x9)
li x10, 0x708e953b44dcee0a
sd x10, 32(x9)
li x10, 0xa391f6cfe3a05510
sd x10, 40(x9)
li x10, 0x6256cb60142f3780
sd x10, 48(x9)
li x10, 0x16b980703bb824cc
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x18, x17
fsgnjx.d f13, f15, f15
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x17, dyn
csrrs x20, fflags, x0
fence.i
mul x15, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.s f16, f14, f16, rtz
csrrs x19, fflags, x0
li x8, 2415919043
lhu x16, 9(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x16, x17
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x12)
csrrsi x19, mtval, 13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x19, x13, 901
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fence.i
feq.d x19, f16, f14
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 15
fmaxm.d f13, f18, f17
csrrs x14, fflags, x0
fsgnjn.s f20, f15, f18
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x18
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x10)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x13
addi x15, x13, -174
c.addiw x18, 18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x13, x16, 978
li x8, 2415919053
c.sd x15, 0(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.s f20, f14, f15, f15, rtz
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x13, rup
csrrs x16, fflags, x0
fcvt.d.l f17, x15, dyn
csrrs x16, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xori x14, x18, 1345
fcvt.wu.d x17, f14, dyn
csrrs x18, fflags, x0
fence.i
fnmsub.s f19, f13, f15, f19, rdn
csrrs x19, fflags, x0
srliw x13, x18, 14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.s f13, f18, f16
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.d x16, f20, rne
csrrs x13, fflags, x0
mulh x18, x13, x15
fround.d f17, f18, dyn
csrrs x18, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sltiu x19, x20, 98
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
mulhsu x17, x14, x19
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 6(x8)
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 38
csrrsi x14, mcause, 20
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 10(x8)
fence.i
lui x14, 385024
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
srlw x19, x20, x16
fence.i
fmin.s f18, f13, f14
csrrs x20, fflags, x0
fleq.d x15, f19, f17
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x18
csrrs x20, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 5(x10)
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x16
fence.i
froundnx.s f18, f19, rne
csrrs x17, fflags, x0
froundnx.d f15, f15, rdn
csrrs x16, fflags, x0
slliw x13, x13, 31
fminm.d f18, f17, f16
csrrs x14, fflags, x0
fnmadd.s f15, f13, f13, f17, rup
csrrs x13, fflags, x0
sllw x13, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x13, x18, x17
fence.i
fnmsub.s f14, f16, f16, f17, rtz
csrrs x17, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 3(x8)
fcvt.w.d x19, f14, rmm
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x13, x16
fle.s x15, f17, f19
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
slt x16, x16, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sll x13, x18, x19
csrrwi x16, time, 4
c.ebreak
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 9(x11)
li x14, -9223372036854775808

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