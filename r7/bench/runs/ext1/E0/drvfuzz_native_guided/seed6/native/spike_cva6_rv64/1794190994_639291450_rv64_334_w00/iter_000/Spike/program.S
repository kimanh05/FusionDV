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
li x13, 0x2cbd3e7f100285bc
li x14, 0xdc8f99124c39001a
li x15, 0x3ab06db98222d3d6
li x16, 0x6dd0490ddf81838d
li x17, 0x9bd1ada67692f0ac
li x18, 0xf1a2ced1c536efeb
li x19, 0x5fb89a2b05d10b02
li x20, 0xb38347fdbc3069ea
li x8, 0x34dd68b4a011ad91
fmv.d.x f13, x8
li x8, 0xadd89c38cb7853f4
fmv.d.x f14, x8
li x8, 0xb0fc12b12b870421
fmv.d.x f15, x8
li x8, 0x7b4d2a61d78bb38c
fmv.d.x f16, x8
li x8, 0xffe5aaef243102d5
fmv.d.x f17, x8
li x8, 0x92012fff48664f67
fmv.d.x f18, x8
li x8, 0x1f024c73a737be7c
fmv.d.x f19, x8
li x8, 0x54b2cd1771835862
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x534b1f2ff22fe354
sd x10, 0(x9)
li x10, 0xeae38e8199265ae6
sd x10, 8(x9)
li x10, 0x2b906bde04f6f71c
sd x10, 16(x9)
li x10, 0x8caeb221510ab9e1
sd x10, 24(x9)
li x10, 0x9bb4c6437f739ff8
sd x10, 32(x9)
li x10, 0xb6f7d770fe327b41
sd x10, 40(x9)
li x10, 0x682015e3d329203e
sd x10, 48(x9)
li x10, 0x3da0b2a00ee5a331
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
fleq.s x15, f18, f14
csrrs x15, fflags, x0
fsgnjx.d f16, f13, f20
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraiw x18, x13, 5
fltq.s x20, f18, f14
csrrs x15, fflags, x0
fmax.s f15, f13, f15
csrrs x15, fflags, x0
li x8, 2415919059
fld f18, 2(x8)
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xori x17, x20, -345
fcvt.w.s x14, f16, dyn
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x15
fcvt.lu.s x18, f17, rtz
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x16, 13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x15
fsgnjx.s f20, f16, f16
csrrs x20, fflags, x0
c.add x14, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x17, x20, x19
fence.i
srli x19, x16, 5
fle.s x20, f14, f14
csrrs x13, fflags, x0
c.lui x17, 0xffff9
c.sub x15, x15
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 13(x9)
fmsub.d f15, f19, f19, f17, rne
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919062
fld f13, 4(x12)
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f18, f15, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x14, f14, f17
csrrs x14, fflags, x0
fmaxm.s f20, f15, f18
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.s x18, f19, f17
csrrs x14, fflags, x0
fmin.s f16, f15, f18
csrrs x19, fflags, x0
li x8, 2415919062
fsw f16, 14(x8)
csrrs x17, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x8)
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 13(x10)
li x17, -4689184837680603410
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x15, mtval, x17
andi x18, x18, 1690
li x12, 2415919063
lhu x13, 14(x12)
fcvt.wu.d x20, f19, rdn
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
remu x17, x17, x18
csrrwi x15, instret, 4
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x13, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5750358733553695942 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9047968018483953652 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f18, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
sraw x19, x14, x20
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.s f15, f15, f20
csrrs x14, fflags, x0
li x9, 2415919046
c.sd x13, 8(x9)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x20, x15
c.or x14, x13
li x2, 2415919065
c.sdsp x18, 8(sp)
c.ebreak
fcvtmod.w.d x17, f15, rtz
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x18, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x17, x14, 365
fle.d x19, f15, f16
csrrs x14, fflags, x0
fence.i
sltu x16, x19, x20
flt.d x15, f14, f13
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x15
fsgnjn.d f14, f13, f20
csrrs x18, fflags, x0
subw x18, x14, x20
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
srli x14, x14, 43
fcvt.s.wu f17, x13, rmm
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 18
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x17, x18, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x13
c.nop
csrrwi x13, fcsr, 29
flt.s x17, f14, f17
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.s f16, f19, rdn
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f18, f13, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
fsgnjx.d f14, f14, f18
csrrs x20, fflags, x0
fcvt.s.wu f20, x14, dyn
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x13, x18
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.and x13, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x19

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