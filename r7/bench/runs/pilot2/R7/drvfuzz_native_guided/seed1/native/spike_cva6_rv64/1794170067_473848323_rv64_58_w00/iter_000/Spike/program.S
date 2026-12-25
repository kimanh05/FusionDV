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
li x13, 0xac5dbefd4e27844c
li x14, 0xafd6298b5d7e3d75
li x15, 0x599e1a8b51200386
li x16, 0x7b7758528b5c9573
li x17, 0xb642419126639c1e
li x18, 0xaad4de86ac3a2e18
li x19, 0x51a79bd5c2f3615c
li x20, 0x4f80f3622f3a843c
li x8, 0x54438de0970c33da
fmv.d.x f13, x8
li x8, 0xc6372379d5404a8a
fmv.d.x f14, x8
li x8, 0x3018d8f7bf1fd9a
fmv.d.x f15, x8
li x8, 0x4dd9a604e9736a6b
fmv.d.x f16, x8
li x8, 0x2f8566829d3a7da8
fmv.d.x f17, x8
li x8, 0x98538a2ef1ad9fb1
fmv.d.x f18, x8
li x8, 0x65df62e10620542e
fmv.d.x f19, x8
li x8, 0x5c65d2ad355700f3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6ed970510420e1f8
sd x10, 0(x9)
li x10, 0x2e6fb40ead3e77e2
sd x10, 8(x9)
li x10, 0x7a6ee7de144bdeb5
sd x10, 16(x9)
li x10, 0x4b8ac84d25b34f14
sd x10, 24(x9)
li x10, 0xa9a42b5d675b441a
sd x10, 32(x9)
li x10, 0xee1c4fbee0615b8a
sd x10, 40(x9)
li x10, 0x8e4249be7d187076
sd x10, 48(x9)
li x10, 0x4ef5b041a2a70c3e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.l f16, x20, rtz
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x17
fli.d f19, 0x1.0p-16
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x19, x20
li x11, 2415919063
sd x18, 14(x11)
c.li x15, 19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x16, x15, x20
fnmadd.d f18, f19, f13, f16, rdn
csrrs x15, fflags, x0
fnmadd.s f13, f13, f19, f15, rtz
csrrs x16, fflags, x0
fadd.s f18, f16, f17, dyn
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.d f13, f19, f19, f16, dyn
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x19
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 0(x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x14, x15
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 14(x11)
csrrs x15, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x17, x16, 21
csrrsi x14, mtval, 9
and x19, x16, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x19, x18
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f15, f20, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919055
fsw f16, 4(x12)
csrrs x18, fflags, x0
li x2, 2415919054
c.lwsp x19, 4(sp)
fsgnj.d f16, f14, f16
csrrs x16, fflags, x0
c.lui x13, 0xfffe3
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x20, x14, 20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -7092455816478334604 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -8535456068535521498 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f13, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fcvt.d.lu f18, x19, dyn
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 37
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 6(x10)
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x13, x19
c.nop
fmv.w.x f16, x16
csrrs x14, fflags, x0
fnmadd.s f14, f15, f18, f16, dyn
csrrs x17, fflags, x0
li x17, 2338725188161662341
csrrs x14, dscratch0, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f14, f14, f20
csrrs x16, fflags, x0
fcvt.l.d x15, f16, dyn
csrrs x20, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x14, x16, 9
fence.tso
fclass.d x13, f13
csrrs x15, fflags, x0
li x9, 2415919071
c.lw x13, 0(x9)
fence.i
xori x18, x16, -1770
srli x18, x19, 37
fsgnj.d f19, f15, f20
csrrs x13, fflags, x0
flt.s x18, f13, f15
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x18, -1721
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x17, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 9
feq.s x13, f20, f15
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 5
fence.i
sraw x20, x14, x18
fnmadd.s f14, f16, f13, f18, rmm
csrrs x20, fflags, x0
csrrci x16, mscratch, 18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.x.w x20, f17
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 10(x8)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f17, f14, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919067
c.lwsp x15, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f18, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x14, x19
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x15
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f14, f19, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 5163367133427916918 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x15, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup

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