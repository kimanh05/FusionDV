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
li x13, 0xebbc86d0e24f0a06
li x14, 0x49d62a4fd8c0f43c
li x15, 0xaf61f42f2e69ba4c
li x16, 0x99d5e2efb9dbb942
li x17, 0x2177afafe0e72e96
li x18, 0x3ee6adc0bb429e91
li x19, 0x3fad565a841702dd
li x20, 0xf51a03183d6f5fae
li x8, 0x9281f653e14da05b
fmv.d.x f13, x8
li x8, 0x86a08658d219b659
fmv.d.x f14, x8
li x8, 0x63d168034a014077
fmv.d.x f15, x8
li x8, 0x14d2c2ae3faa8f2a
fmv.d.x f16, x8
li x8, 0xd11c3f2fe3250345
fmv.d.x f17, x8
li x8, 0xe6252b83ee735c4
fmv.d.x f18, x8
li x8, 0xf162f6520afa22b5
fmv.d.x f19, x8
li x8, 0xdefd562e8aa2b7c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6dcc54b625c9a82e
sd x10, 0(x9)
li x10, 0x49f79f3932130be1
sd x10, 8(x9)
li x10, 0x39d426727e7c3c26
sd x10, 16(x9)
li x10, 0x5d456068bf54a8fd
sd x10, 24(x9)
li x10, 0x515f696ef4f88e0c
sd x10, 32(x9)
li x10, 0x3b040a70c19c4600
sd x10, 40(x9)
li x10, 0x252009824cfa9bb5
sd x10, 48(x9)
li x10, 0x6631fa803f9f7a00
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
fmax.s f20, f20, f14
csrrs x15, fflags, x0
fdiv.s f18, f15, f20, rup
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x20, x19
fcvt.w.s x18, f17, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -3983766807573480524 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3297430565773306062 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f14, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.w f13, x20, rdn
csrrs x19, fflags, x0
fle.d x18, f20, f20
csrrs x15, fflags, x0
fmaxm.d f15, f13, f19
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x18, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
addiw x13, x17, -1957
csrrsi x19, cycle, 9
fence.i
c.andi x14, 27
fround.s f14, f14, rne
csrrs x16, fflags, x0
fence.i
fnmadd.d f18, f20, f20, f13, rup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f20, f19, f18
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x18, x19, x20
fence.i
c.nop
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
fnmadd.s f16, f19, f19, f13, rup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x18, x13
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.d.w f16, x19
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x20
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x14, x18
c.addi16sp sp, 16
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 2(x11)
csrrs x14, fflags, x0
fcvt.s.w f13, x18, dyn
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x15
csrrsi x14, mtval2, 24
fence.i
c.lui x19, 0x4
fence.i
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 12(x9)
fmv.x.w x15, f16
csrrs x18, fflags, x0
fmin.d f15, f15, f15
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919043
sw x18, 5(x12)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x17
c.subw x14, x15
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 16(x9)
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.s x17, f15, rdn
csrrs x18, fflags, x0
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x14, x19, x19
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x20, x20
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 14(x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x20
fadd.d f16, f15, f15, rmm
csrrs x15, fflags, x0
fmadd.d f18, f18, f15, f16, dyn
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x16, rup
csrrs x14, fflags, x0
li x9, 2415919072
ld x18, 15(x9)
fmadd.s f19, f13, f14, f14, dyn
csrrs x17, fflags, x0
sll x15, x15, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
c.andi x13, -19
c.srai x13, 45
fadd.s f14, f13, f18, dyn
csrrs x16, fflags, x0
fcvt.s.l f19, x17, dyn
csrrs x20, fflags, x0
li x17, 2524893957469472191
csrrc x14, dscratch0, x17
fsgnjn.d f16, f19, f19
csrrs x18, fflags, x0
li x9, 2415919063
sw x19, 8(x9)
fdiv.d f15, f15, f14, rdn
csrrs x19, fflags, x0
fcvt.wu.s x13, f15, rne
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x18, x14, x17
fcvt.l.s x16, f13, rtz
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x14, x16, x19
fence.i
remw x17, x18, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
sub x14, x20, x20
fcvtmod.w.d x14, f14, rtz
csrrs x19, fflags, x0
addi x15, x13, -1340
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x13
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f17, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x17, -1 # SDModel boundary_value: integer boundary operand
and x18, x17, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addi x14, -5
c.slli x19, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f15, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
and x14, x18, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x19
c.add x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0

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