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
li x13, 0x76ab0be99a80bfa9
li x14, 0xd29bc5ff7179907c
li x15, 0xf20ec1410c40eac4
li x16, 0x1dd3fb0e8ef25d9a
li x17, 0xdb38fd6394e4d05f
li x18, 0x5024fb9c7714c65
li x19, 0xa3c884946c916822
li x20, 0x65f797ef9935fe81
li x8, 0xddd98bde87b58bec
fmv.d.x f13, x8
li x8, 0xed36bc63fb396084
fmv.d.x f14, x8
li x8, 0x492e60a77375ceee
fmv.d.x f15, x8
li x8, 0x77fc21f2af2e5b51
fmv.d.x f16, x8
li x8, 0xcb77fd12cd27d552
fmv.d.x f17, x8
li x8, 0x250f49b6fcde9755
fmv.d.x f18, x8
li x8, 0x69203b0174cc8fbb
fmv.d.x f19, x8
li x8, 0xd199f1f278d114db
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbaf49cd443f083e9
sd x10, 0(x9)
li x10, 0xe7245f745a2efc5d
sd x10, 8(x9)
li x10, 0x48c63da8fb8962a5
sd x10, 16(x9)
li x10, 0x842df523ecd2e830
sd x10, 24(x9)
li x10, 0x86719a67787d1a22
sd x10, 32(x9)
li x10, 0x573052f7871a69d1
sd x10, 40(x9)
li x10, 0x4d33a01c4eab9992
sd x10, 48(x9)
li x10, 0xc77a2c321611a540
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
feq.s x18, f18, f16
csrrs x13, fflags, x0
fcvt.lu.s x19, f17, rup
csrrs x14, fflags, x0
fmaxm.s f15, f15, f13
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
ori x13, x18, 2012
li x11, 2415919051
c.lw x15, 12(x11)
fcvtmod.w.d x18, f17, rtz
csrrs x14, fflags, x0
mulhsu x13, x14, x16
c.srai x15, 20
li x11, 2415919065
c.sw x13, 4(x11)
fence orw, ior
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 1(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f20, f19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f19, f20, f16
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x16, x14, -1141
li x2, 2415919061
c.swsp x18, 8(sp)
fcvt.lu.s x19, f14, dyn
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x19
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 13(x11)
li x2, 2415919055
c.lwsp x14, 0(sp)
fmv.d.x f13, x19
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x19, x19
fsqrt.s f19, f17, rup
csrrs x17, fflags, x0
remu x18, x16, x14
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 15(x9)
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x18, x15
fmul.d f13, f18, f13, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fdiv.s f14, f16, f20, rdn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -7170333089849884129 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x17, x13
fcvt.d.wu f18, x19
csrrs x17, fflags, x0
fence.i
li x2, 2415919059
c.ldsp x15, 8(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x14, rne
csrrs x17, fflags, x0
fence.i
fence.i
addw x16, x19, x19
c.lui x13, 0x7
divu x19, x18, x13
c.addiw x17, 25
sllw x20, x17, x17
fli.s f17, 2.0
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x19, dyn
csrrs x14, fflags, x0
c.andi x14, -26
c.li x19, 14
c.ebreak
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 12(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x14
fence.i
sltu x18, x14, x14
div x20, x16, x17
fmin.s f19, f16, f13
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrci x19, time, 0
fence.i
sltiu x14, x14, 1685
fsgnjn.s f15, f19, f20
csrrs x13, fflags, x0
fsub.d f19, f16, f14, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f19, f20, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.s f15, f18, f20
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -7686633512933806426
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x19, time, x14
xori x17, x17, -1923
c.ebreak
fence.i
fcvt.d.l f16, x20, dyn
csrrs x15, fflags, x0
fli.s f19, 8.0
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f16, f14, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.d x16, f16
csrrs x18, fflags, x0
fsgnjn.d f14, f17, f18
csrrs x13, fflags, x0
divu x19, x17, x15
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.w f16, x17, rdn
csrrs x18, fflags, x0
c.srli x15, 15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x15, x17, 19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srai x17, x13, 52
li x8, 2415919050
flw f14, 10(x8)
csrrs x17, fflags, x0
c.or x14, x15
fltq.d x20, f14, f14
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i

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