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
li x13, 0x1cf736648848169c
li x14, 0xce9c79d481e4bb03
li x15, 0xb4e3dce7f8be6eae
li x16, 0x285f03cc7adf47a6
li x17, 0xc0a85b80525cf563
li x18, 0xc0426d860046fb2
li x19, 0xc2835ec9f1486430
li x20, 0x4482d48a2d00ee19
li x8, 0x84337f42d7e88159
fmv.d.x f13, x8
li x8, 0xf1eb7ff95ebe45d2
fmv.d.x f14, x8
li x8, 0xf2cd3a74d8174f16
fmv.d.x f15, x8
li x8, 0x7c672aae28bc773
fmv.d.x f16, x8
li x8, 0x70611ccd5873412f
fmv.d.x f17, x8
li x8, 0x8cb2f8d0e6e0546
fmv.d.x f18, x8
li x8, 0x9c65376626b6890e
fmv.d.x f19, x8
li x8, 0xfbf4b79db81edd4d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5d4604ac8d471a0d
sd x10, 0(x9)
li x10, 0xa201540aced85e5f
sd x10, 8(x9)
li x10, 0xd999c47e9b9fd048
sd x10, 16(x9)
li x10, 0x25aaa8fb3bdadac6
sd x10, 24(x9)
li x10, 0xd5684f11457a86e
sd x10, 32(x9)
li x10, 0x2ed85ee396cc016b
sd x10, 40(x9)
li x10, 0x8484b5fb648ea14
sd x10, 48(x9)
li x10, 0xa9a15e2fdcd51ec9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srai x13, 63
li x2, 2415919067
c.ldsp x14, 0(sp)
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x18, x20
fence.i
fcvt.s.wu f15, x14, rup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.s f18, f19, f18, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
remuw x15, x17, x18
fence.i
fsqrt.d f14, f13, dyn
csrrs x15, fflags, x0
li x2, 2415919055
c.ldsp x20, 0(sp)
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x16, rdn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 3(x8)
csrrs x20, fflags, x0
fence.i
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x15, x14, x19
mulh x20, x16, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.s f16, f14, f19
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 16(sp)
li x18, 0 # SDModel boundary_value: integer boundary operand
sltu x19, x18, x15
divw x16, x20, x15
fsgnjx.d f15, f14, f14
csrrs x15, fflags, x0
fminm.s f14, f14, f20
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f13, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srli x15, 10
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x16, fflags, x0
li x10, 2415919053
fsw f15, 12(x10)
csrrs x13, fflags, x0
andi x18, x18, 1071
mulhu x15, x20, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x19, x13
divuw x18, x18, x20
fcvt.d.l f14, x13, dyn
csrrs x15, fflags, x0
fnmadd.s f17, f16, f18, f16, rtz
csrrs x17, fflags, x0
fence.i
lui x20, 778240
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
c.lui x17, 0xfffee
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f19, f13, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, dyn
csrrs x19, fflags, x0
csrrsi x19, dscratch0, 14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1239503584 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2682999852 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f14, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919040
c.lw x15, 0(x11)
csrrci x14, mtval, 10
li x20, 1 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x19
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 8(x8)
fence.i
and x18, x14, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x13, fflags, x0
fnmsub.d f13, f15, f13, f19, dyn
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhu x19, x16, x13
c.slli x13, 12
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f14, f18, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f17, 4.0
csrrs x18, fflags, x0
fmsub.d f17, f19, f18, f20, rmm
csrrs x19, fflags, x0
li x9, 2415919066
sw x20, 7(x9)
c.addiw x18, -29
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -20
li x2, 2415919072
c.lwsp x13, 0(sp)
remu x13, x14, x18
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x14, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sll x13, x20, x20
sltu x16, x13, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x17, rdn
csrrs x13, fflags, x0
fnmadd.d f15, f15, f19, f17, dyn
csrrs x19, fflags, x0
sltiu x15, x20, 13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f17, f18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.d f15, f14, f13, rup
csrrs x13, fflags, x0
li x13, 137
csrrs x13, fcsr, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
xor x17, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
slli x18, x16, 17
fmadd.s f18, f17, f16, f19, dyn
csrrs x17, fflags, x0
fcvt.d.l f13, x15, rtz
csrrs x18, fflags, x0
fmsub.d f17, f20, f15, f15, rup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 23
mulh x15, x20, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)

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