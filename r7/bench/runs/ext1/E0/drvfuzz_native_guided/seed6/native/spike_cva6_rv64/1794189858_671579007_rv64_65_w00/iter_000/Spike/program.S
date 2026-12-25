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
li x13, 0x1ea9c9c42531a7f2
li x14, 0x97a739e28f6d0582
li x15, 0x2d84253b9ad9a722
li x16, 0xdd4c8186b9f3116
li x17, 0x1fbc4586f4f8aaad
li x18, 0x1244f87defc93eed
li x19, 0x432ad09f2e0cf6f0
li x20, 0x7ca8c7989c4e5a0d
li x8, 0x2d5165953eb8dc0
fmv.d.x f13, x8
li x8, 0xc06d480cb41f6b00
fmv.d.x f14, x8
li x8, 0x9a1ecabe62a40408
fmv.d.x f15, x8
li x8, 0xd7434d025b615bb
fmv.d.x f16, x8
li x8, 0xff71d87ef79f7102
fmv.d.x f17, x8
li x8, 0x505dcf1ff13afd2b
fmv.d.x f18, x8
li x8, 0x829a9de2dc432055
fmv.d.x f19, x8
li x8, 0xa547a8733f5728b9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd887dbc684fe34f5
sd x10, 0(x9)
li x10, 0x6928d20b4a88e2ee
sd x10, 8(x9)
li x10, 0x99a558716615b674
sd x10, 16(x9)
li x10, 0xab6ab2731d841b5f
sd x10, 24(x9)
li x10, 0x1642151b8c84aab8
sd x10, 32(x9)
li x10, 0x7f15fae68cd0f074
sd x10, 40(x9)
li x10, 0x95524dbfc91ba40e
sd x10, 48(x9)
li x10, 0xccd51b7ca4a0ff98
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
fminm.d f14, f17, f15
csrrs x17, fflags, x0
fence.i
li x2, 2415919071
c.swsp x20, 16(sp)
c.li x15, 10
remuw x15, x13, x15
fround.d f17, f20, rdn
csrrs x20, fflags, x0
rem x14, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.li x18, -16
c.and x14, x13
c.addi16sp sp, 16
fmv.d.x f20, x20
csrrs x16, fflags, x0
divu x15, x17, x14
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 13(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 5(x10)
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 15(x11)
fdiv.d f15, f16, f15, rne
csrrs x18, fflags, x0
remu x20, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919032
c.lw x13, 0(x8)
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x19, x18
fcvtmod.w.d x17, f16, rtz
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x16, x17
c.add x17, x13
fcvt.w.d x15, f13, rmm
csrrs x16, fflags, x0
fence.i
fdiv.s f16, f13, f14, rdn
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x17, x16, x19
c.ebreak
froundnx.d f16, f19, rtz
csrrs x16, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 7(x9)
slt x20, x18, x18
fence.i
fsub.s f19, f20, f18, rne
csrrs x18, fflags, x0
li x8, 2415919049
lb x18, 5(x8)
remw x20, x13, x16
fence.i
c.ebreak
fence.i
fli.s f19, 2.0
csrrs x16, fflags, x0
fence.i
c.addi x14, -7
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x19, f17, f20
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.s x20, f14, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 16(sp)
li x17, 1074276676
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x20, dcsr, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x13, x17, -858
fcvt.s.lu f17, x20, dyn
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x14
csrrs x18, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.s f18, f15, f17
csrrs x16, fflags, x0
flt.d x19, f20, f13
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f14, f17, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.s f17, f13, f17, f15, dyn
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x20, x20, x16
divw x17, x17, x14
li x12, 2415919041
c.sw x14, 0(x12)
fence.i
fmin.s f14, f15, f20
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
fminm.s f18, f19, f13
csrrs x19, fflags, x0
div x13, x13, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x17, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x17, x18, -521
sraw x18, x17, x15
c.addi x20, 22
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f15, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x14, x17, x20
fence.i
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 15(x12)
csrrs x18, fflags, x0
fround.s f16, f14, rmm
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x17, fflags, x0
sraiw x17, x16, 24
csrrci x16, dscratch1, 7
divu x13, x16, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f15, f20, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919064
c.ldsp x13, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup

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