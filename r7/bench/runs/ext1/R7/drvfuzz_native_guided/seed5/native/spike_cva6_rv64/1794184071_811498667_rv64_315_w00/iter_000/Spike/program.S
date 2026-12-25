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
li x13, 0xa382e1ce98f3c84e
li x14, 0x1d3fc88431b7e184
li x15, 0x375dfe72faa8a4e3
li x16, 0xc81df5fa01d95915
li x17, 0x451427a9da3e8dca
li x18, 0x6e175da530095264
li x19, 0xdac94e27d7302787
li x20, 0x836a830f56a47e7c
li x8, 0x65ac2878b1594387
fmv.d.x f13, x8
li x8, 0xd2cdebc6ba50663c
fmv.d.x f14, x8
li x8, 0xeb5744529824fd26
fmv.d.x f15, x8
li x8, 0x6011e1a32263edad
fmv.d.x f16, x8
li x8, 0xc8ddba9e104dc758
fmv.d.x f17, x8
li x8, 0x75c13324f846eae6
fmv.d.x f18, x8
li x8, 0x79c7907fef221935
fmv.d.x f19, x8
li x8, 0xf19f604fffe9eaa
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x71a472f9f95550f4
sd x10, 0(x9)
li x10, 0xe9a3d6a30ab2ff3f
sd x10, 8(x9)
li x10, 0x4fa521957d90f5a1
sd x10, 16(x9)
li x10, 0xb6a27e86499b4f1
sd x10, 24(x9)
li x10, 0x1cd5880c615eb68a
sd x10, 32(x9)
li x10, 0x26cf53705fc0a16f
sd x10, 40(x9)
li x10, 0x20bd3a24568a7abf
sd x10, 48(x9)
li x10, 0x3aa84aeeb493a81d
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
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f16, f14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6281733455444248760
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch0, x19
fence.i
fence.i
remw x17, x14, x19
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
addi x19, x13, 241
froundnx.s f16, f15, rmm
csrrs x18, fflags, x0
fmsub.d f17, f17, f13, f18, rtz
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x19, x14
li x11, 2415919061
sh x19, 7(x11)
li x10, 2415919044
flw f15, 9(x10)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slt x13, x18, x15
li x15, -9223372036854775789
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x19, mcause, x15
fmin.s f13, f15, f19
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2309993322402626920
csrrc x16, cycle, x14
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 8(x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
c.slli x18, 30
fence.i
c.li x19, 13
fsgnjn.d f16, f16, f16
csrrs x13, fflags, x0
fence.i
mulhu x16, x14, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x16
csrrs x19, fflags, x0
sraiw x14, x20, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x16, f15, f18
csrrs x14, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x11)
c.addw x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
sltiu x18, x18, -398
fdiv.d f13, f14, f14, rdn
csrrs x18, fflags, x0
li x9, 2415919055
fsw f20, 4(x9)
csrrs x19, fflags, x0
fleq.d x13, f14, f18
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x19, rtz
csrrs x19, fflags, x0
li x19, -735975158847367725
csrrs x20, instret, x19
li x10, 2415919033
c.sd x15, 8(x10)
c.addw x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x13, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x19, x16, 8
sra x13, x20, x14
c.addiw x17, 0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x19, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
div x19, x13, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x18, x16
fnmadd.d f13, f18, f19, f19, dyn
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x14, x15
fli.s f13, 0x1.0p-3
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x16, 31
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
sllw x18, x13, x18
divw x14, x18, x17
fcvtmod.w.d x14, f18, rtz
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x14, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.s x19, f19, dyn
csrrs x14, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 9(x9)
csrrs x20, fflags, x0
fence ow, or
fminm.d f18, f14, f14
csrrs x18, fflags, x0
sltiu x20, x20, 1156
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x15, 1875
divw x15, x17, x16
fence.i
fence.i
fence.i
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x16, x17
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 3(x10)
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x15, rne
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, dyn
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
fcvt.lu.d x19, f15, rtz
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 24
c.add x20, x17
fmul.s f15, f14, f14, rup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.d f20, f13, f16, rmm
csrrs x17, fflags, x0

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