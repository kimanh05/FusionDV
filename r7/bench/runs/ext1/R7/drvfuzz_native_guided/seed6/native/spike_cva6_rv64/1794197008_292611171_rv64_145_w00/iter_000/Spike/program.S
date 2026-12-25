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
li x13, 0x6270095be5895da5
li x14, 0x326b5e950033173e
li x15, 0xbf9f6883905b878d
li x16, 0x84cbae009766279b
li x17, 0x968015321e121e53
li x18, 0x68dba90ae17db51a
li x19, 0x2d207bc45047f2b6
li x20, 0xa12abf41137908dc
li x8, 0xcc7336d03dc58784
fmv.d.x f13, x8
li x8, 0x3e4375dfe6e29d90
fmv.d.x f14, x8
li x8, 0x1fb1f99d895dddbf
fmv.d.x f15, x8
li x8, 0x1fe98090454522e4
fmv.d.x f16, x8
li x8, 0xd7c399c985e4944e
fmv.d.x f17, x8
li x8, 0xa2503839e7f035f4
fmv.d.x f18, x8
li x8, 0xdba7280022d49e23
fmv.d.x f19, x8
li x8, 0x8d480e09bff656ee
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8fb48f5e532ed417
sd x10, 0(x9)
li x10, 0x97c8e4e8a8797e7d
sd x10, 8(x9)
li x10, 0x6be87efe03ccdc81
sd x10, 16(x9)
li x10, 0x84401a7585263826
sd x10, 24(x9)
li x10, 0xe08b70f0733df29b
sd x10, 32(x9)
li x10, 0x6bd89d053204f94
sd x10, 40(x9)
li x10, 0x91ec0c0048d76b87
sd x10, 48(x9)
li x10, 0x3d90b879b14b0528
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
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x14, x16
fround.s f17, f19, dyn
csrrs x15, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x11)
fence.i
c.addiw x14, 0
xor x20, x16, x18
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 3(x12)
csrrs x16, fflags, x0
fmv.x.d x14, f19
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fsub.d f17, f15, f17, rmm
csrrs x17, fflags, x0
remw x18, x13, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3079435076 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 253466021 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f19, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x9, 2415919054
fsw f18, 4(x9)
csrrs x18, fflags, x0
fence.i
fminm.s f13, f14, f18
csrrs x19, fflags, x0
li x13, 1108020304
csrrw x20, dcsr, x13
c.srai x13, 19
li x18, 38545265705605291
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrw x20, time, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f18, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srli x13, 7
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x14, x18, -1928
fence.i
fli.s f16, 0x1.0p-4
csrrs x18, fflags, x0
mulw x14, x19, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x15, x16
lui x20, 61440
fmax.s f17, f14, f13
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sra x20, x18, x13
subw x13, x18, x17
fcvt.d.w f17, x19
csrrs x16, fflags, x0
fnmadd.d f13, f17, f18, f19, rmm
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x13, x18
fcvt.s.w f20, x18, rtz
csrrs x17, fflags, x0
c.srai x15, 33
c.ebreak
addiw x15, x15, 815
fmax.d f15, f15, f13
csrrs x16, fflags, x0
froundnx.s f15, f18, rne
csrrs x20, fflags, x0
fcvt.w.s x16, f16, rtz
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x16
li x2, 2415919043
c.swsp x16, 16(sp)
fcvt.s.wu f18, x19, dyn
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x18, x20
fence.i
li x14, 4
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrc x15, frm, x14
fence.i
li x9, 2415919052
c.sw x14, 16(x9)
c.sub x15, x15
fli.d f18, 0.375
csrrs x15, fflags, x0
remu x18, x15, x18
fcvt.wu.d x17, f16, dyn
csrrs x16, fflags, x0
sltu x20, x13, x15
fence.i
li x16, 56
csrrs x17, fcsr, x16
li x12, 2415919052
c.lw x14, 8(x12)
slli x20, x14, 3
li x18, -6492667610338803250
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x18, mtval, x18
fsqrt.s f17, f15, dyn
csrrs x20, fflags, x0
c.addiw x14, 16
c.addi x20, -25
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -14
feq.d x17, f15, f14
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f18, 0.25
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -32
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x20, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.d f19, f18, f15, f19, rup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fmul.s f18, f14, f16, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f20, f15, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x19, x13
fli.d f15, 1.25
csrrs x19, fflags, x0
fmaxm.s f20, f19, f15
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
c.sub x14, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x18
fmaxm.s f20, f17, f18
csrrs x14, fflags, x0
fminm.s f13, f20, f15
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.d x14, f13, f16
csrrs x14, fflags, x0
li x9, 2415919046
sb x17, 15(x9)
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 7(x11)
add x13, x20, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -4149928498274402537 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -6621390652425130374 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup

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