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
li x13, 0x939e86d265201960
li x14, 0xf9ca5c637d02c6d7
li x15, 0x126e25e99213592d
li x16, 0xfcd853079e2a1eb4
li x17, 0x35b446f30351ad43
li x18, 0xf1f23a23851025a6
li x19, 0xfe2182b2105e852e
li x20, 0x67307e68e52accf8
li x8, 0x271fcf164388827
fmv.d.x f13, x8
li x8, 0xca7008ab192fd54b
fmv.d.x f14, x8
li x8, 0x9a51f6f0ddb765b7
fmv.d.x f15, x8
li x8, 0xe02679edaf43d52b
fmv.d.x f16, x8
li x8, 0x762f7cdc2a036aea
fmv.d.x f17, x8
li x8, 0x5d06d9bfd94a46b5
fmv.d.x f18, x8
li x8, 0xe0faf777286cf88b
fmv.d.x f19, x8
li x8, 0xa1bc86a45a21f3e3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9e1f6e80abf2a5e3
sd x10, 0(x9)
li x10, 0x4e360f4a91c40aed
sd x10, 8(x9)
li x10, 0xb29daeed0af12e4d
sd x10, 16(x9)
li x10, 0x2a48b153dca957bc
sd x10, 24(x9)
li x10, 0xc9e3833fdd20df38
sd x10, 32(x9)
li x10, 0xfb5fd7f69fa33b79
sd x10, 40(x9)
li x10, 0x119f9d3739c8dfab
sd x10, 48(x9)
li x10, 0x4755acfb60869555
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
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x13, x14
fminm.d f14, f17, f17
csrrs x19, fflags, x0
fnmsub.s f13, f18, f19, f18, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f14, f13, f19
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x14
mulhsu x15, x17, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x16, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f18, f13, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.s f20, f20, f18, f14, rup
csrrs x17, fflags, x0
c.slli x19, 11
c.addw x13, x15
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x8)
divu x18, x17, x20
c.xor x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 8
fence.i
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -4910371940453425149 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -446452109029422658 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f19, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 12(x10)
fmul.s f14, f18, f19, rup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.x.d x16, f20
csrrs x14, fflags, x0
li x8, 2415919048
sb x16, 16(x8)
fsgnjn.s f18, f15, f16
csrrs x16, fflags, x0
fcvt.wu.s x16, f20, rtz
csrrs x19, fflags, x0
fence.i
fcvt.l.d x14, f18, rmm
csrrs x20, fflags, x0
li x2, 2415919052
c.sdsp x15, 8(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sra x20, x15, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f14, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.s f19, f17, dyn
csrrs x15, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x15, x14
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x17, x14
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 7(x11)
fmsub.d f15, f20, f20, f15, rmm
csrrs x14, fflags, x0
c.ebreak
srli x13, x14, 6
andi x19, x18, 1720
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x16
fence.i
fcvt.d.l f19, x13, rne
csrrs x16, fflags, x0
mul x20, x20, x14
fli.s f13, 1.0
csrrs x17, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 16(sp)
addw x19, x14, x16
li x16, 29
csrrs x13, fflags, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x19, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f20, f19, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
srai x15, x16, 51
fminm.d f18, f17, f20
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x20, x19
fence.i
fmsub.d f14, f15, f20, f14, rdn
csrrs x14, fflags, x0
fence.i
c.li x16, -13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x17, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
remuw x16, x19, x19
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 5(x10)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, dyn
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x13, x13, 1
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x14, x14, x17
fence.i
mulh x19, x14, x19
fltq.s x16, f15, f14
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f19, f20, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f14, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
srli x13, x20, 37
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x14, rmm
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x13, x20, x16
fcvt.s.wu f15, x18, rmm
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