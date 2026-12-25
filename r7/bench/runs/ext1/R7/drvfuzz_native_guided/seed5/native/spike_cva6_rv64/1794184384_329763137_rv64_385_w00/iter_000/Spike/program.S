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
li x13, 0xa7ab7977dd226c30
li x14, 0x52a5124d3b50caaa
li x15, 0xb726aac17c21198e
li x16, 0xac0d93d757539ec9
li x17, 0xa19bfeb375cfe783
li x18, 0x996735e418d345e8
li x19, 0xfed4097a2f6685a5
li x20, 0xb8c809077da02d1e
li x8, 0x947726de032be9d2
fmv.d.x f13, x8
li x8, 0x46c64a85e0741ed5
fmv.d.x f14, x8
li x8, 0x13cf246cf084caad
fmv.d.x f15, x8
li x8, 0x913df1792d9f2b04
fmv.d.x f16, x8
li x8, 0x8e6fcd9b987457b1
fmv.d.x f17, x8
li x8, 0x6b9d06fa3c58c00
fmv.d.x f18, x8
li x8, 0xcfac4061d591d64b
fmv.d.x f19, x8
li x8, 0x3ce599bba0f2f22f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe3a6a3f94026536b
sd x10, 0(x9)
li x10, 0xe3ec798cf5167b60
sd x10, 8(x9)
li x10, 0x21c15ea8b5ba158a
sd x10, 16(x9)
li x10, 0xdef3aff75348fb63
sd x10, 24(x9)
li x10, 0x99df9fd4d029d63d
sd x10, 32(x9)
li x10, 0xfbe382fd66039d8e
sd x10, 40(x9)
li x10, 0x7b517b4d405db2c5
sd x10, 48(x9)
li x10, 0xd83686ae268dd4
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
remuw x19, x15, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x20, x15
mulh x20, x13, x19
csrrwi x19, fflags, 19
fence.i
srl x18, x20, x19
fltq.s x13, f18, f20
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919034
flw f14, 1(x9)
csrrs x18, fflags, x0
fence.i
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919064
lb x16, 15(x11)
fnmsub.d f15, f20, f16, f20, dyn
csrrs x15, fflags, x0
c.nop
fnmadd.s f15, f13, f15, f20, dyn
csrrs x15, fflags, x0
fsgnj.s f18, f15, f14
csrrs x17, fflags, x0
fltq.d x19, f19, f14
csrrs x18, fflags, x0
li x13, 1090753156
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x16, dcsr, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919048
c.lw x15, 4(x12)
fcvt.lu.d x18, f14, rdn
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, rup
csrrs x17, fflags, x0
mulhsu x19, x18, x17
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x13, x19
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xori x13, x14, -841
li x18, -1 # SDModel boundary_value: integer boundary operand
and x19, x18, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x13, x13, x19
fleq.d x18, f18, f15
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x17, x19, 10
fence.tso
fcvt.d.l f14, x19, dyn
csrrs x15, fflags, x0
addiw x15, x18, 224
fltq.s x18, f15, f15
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x16, x14, x20
remu x17, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 15(x8)
div x16, x15, x16
fnmsub.s f15, f19, f18, f18, rdn
csrrs x16, fflags, x0
fcvt.d.wu f17, x17
csrrs x18, fflags, x0
li x19, -7810413306670783180
csrrs x17, instret, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x16, x18, x20
divuw x16, x20, x19
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 11(x8)
csrrs x17, fflags, x0
subw x19, x14, x13
li x11, 2415919035
fsw f19, 0(x11)
csrrs x18, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x13, x20
li x12, 2415919033
c.sw x14, 8(x12)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 8(x10)
c.lui x14, 0xfffe4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x14, dyn
csrrs x16, fflags, x0
feq.d x20, f14, f15
csrrs x15, fflags, x0
divu x20, x13, x13
fence.i
fmin.s f19, f17, f14
csrrs x17, fflags, x0
fnmadd.s f15, f19, f14, f14, dyn
csrrs x15, fflags, x0
li x20, 30
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrs x16, fflags, x20
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x12)
mulhu x19, x13, x13
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addi16sp sp, 16
fltq.s x19, f16, f13
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f19, f18, f20, f16, rmm
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.d x17, f16
csrrs x17, fflags, x0
fmax.d f13, f15, f13
csrrs x18, fflags, x0
ori x19, x19, 1893
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x15, x13
fsgnjn.d f15, f19, f16
csrrs x19, fflags, x0
li x2, 2415919047
c.ldsp x18, 8(sp)
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x20, x15, x15
fcvt.d.wu f16, x15
csrrs x18, fflags, x0
li x9, 2415919055
fld f16, 12(x9)
csrrs x16, fflags, x0
c.srai x13, 46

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