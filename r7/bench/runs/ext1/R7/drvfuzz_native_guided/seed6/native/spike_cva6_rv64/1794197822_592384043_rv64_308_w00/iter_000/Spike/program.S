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
li x13, 0x1d61213362a04ec2
li x14, 0xd54b5f7bfee8917f
li x15, 0xaba681ca8245b877
li x16, 0xd0265842147923bc
li x17, 0xd884aa26b7a10bb7
li x18, 0x4c794a4bba1b5075
li x19, 0x72622a15471750a1
li x20, 0x1283603a3a6d52b2
li x8, 0xd42c4b1275d412a4
fmv.d.x f13, x8
li x8, 0x4b30d51ba25b6e14
fmv.d.x f14, x8
li x8, 0xddd58e6839beb5ac
fmv.d.x f15, x8
li x8, 0x729cebb8258d61db
fmv.d.x f16, x8
li x8, 0x131a723f4781c6a
fmv.d.x f17, x8
li x8, 0xfa3e7ff9719c1ad4
fmv.d.x f18, x8
li x8, 0x62266db19df1514d
fmv.d.x f19, x8
li x8, 0x4bbe1548cad2b7eb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcfc6205f4a5fddb9
sd x10, 0(x9)
li x10, 0x4eb270f0a4893d50
sd x10, 8(x9)
li x10, 0xfd4fd722b322c09a
sd x10, 16(x9)
li x10, 0xd96ad2be62230473
sd x10, 24(x9)
li x10, 0xd0eda5d297d07766
sd x10, 32(x9)
li x10, 0x93c360baab03aaf1
sd x10, 40(x9)
li x10, 0x3aec8a4c0512b70
sd x10, 48(x9)
li x10, 0x5ba2a0285572d413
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
divu x18, x15, x20
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 5(x10)
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 12(x12)
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 11(x12)
csrrs x14, fflags, x0
fround.s f14, f13, dyn
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fcvtmod.w.d x20, f20, rtz
csrrs x19, fflags, x0
divw x13, x20, x17
divuw x18, x17, x20
li x10, 2415919061
ld x20, 16(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhsu x14, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
slliw x17, x20, 1
fmin.s f18, f18, f16
csrrs x18, fflags, x0
li x9, 2415919061
c.ld x14, 0(x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f17, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.slli x15, 45
sltu x14, x18, x19
fmsub.d f13, f18, f13, f15, dyn
csrrs x16, fflags, x0
flt.s x19, f16, f16
csrrs x16, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x14
csrrs x15, fflags, x0
xori x19, x15, -1516
fcvt.s.d f16, f17, rup
csrrs x16, fflags, x0
fnmsub.s f15, f20, f20, f17, rdn
csrrs x14, fflags, x0
froundnx.d f17, f17, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f19, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 14
fleq.d x18, f16, f18
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f16, f20, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, rup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x20, x14
fence.i
fence.i
c.lui x17, 0x4
feq.s x20, f18, f13
csrrs x15, fflags, x0
fsgnj.s f13, f17, f16
csrrs x16, fflags, x0
li x13, 124
csrrs x14, fcsr, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 2
sraiw x20, x13, 9
li x20, -9015392415283498141
csrrc x20, mtval2, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x17, x19
fsgnjn.d f19, f18, f20
csrrs x19, fflags, x0
c.xor x14, x14
c.li x14, -6
li x9, 2415919067
sd x13, 4(x9)
fsgnjx.s f14, f14, f14
csrrs x20, fflags, x0
fmadd.s f20, f16, f20, f15, rne
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f13, f16, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.slli x20, 58
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fltq.s x13, f17, f19
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fmv.w.x f18, x18
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 0(x10)
csrrs x14, fflags, x0
li x10, 2415919036
c.lw x14, 16(x10)
li x10, 2415919034
fsw f16, 11(x10)
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x14, dyn
csrrs x16, fflags, x0
divuw x17, x13, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 8(sp)
remu x18, x14, x17
mulh x18, x18, x16
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 8(x11)
srliw x17, x16, 24
fmaxm.s f18, f14, f20
csrrs x14, fflags, x0
fsgnjn.d f13, f13, f20
csrrs x14, fflags, x0
remw x16, x20, x17
divw x17, x13, x20
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x19, x18
fle.s x18, f16, f16
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x15
remw x20, x16, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fle.d x17, f13, f17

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