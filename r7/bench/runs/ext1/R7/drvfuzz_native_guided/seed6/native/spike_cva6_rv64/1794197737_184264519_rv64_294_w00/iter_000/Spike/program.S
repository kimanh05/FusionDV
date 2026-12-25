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
li x13, 0xbaad8d0f65354a6
li x14, 0xa68d192fb08daaac
li x15, 0xf33a32b7a612abc1
li x16, 0x321460287c0fb12
li x17, 0x3fd620e0726922fb
li x18, 0x465ce33965ce84c1
li x19, 0x31ef1e4ccfb5f5e2
li x20, 0xb739a923ea010a5d
li x8, 0x96f4fd33e686f7f8
fmv.d.x f13, x8
li x8, 0x12cca0ec160558b2
fmv.d.x f14, x8
li x8, 0xb873f4bd5cf3233a
fmv.d.x f15, x8
li x8, 0x4ce83d8aa0760662
fmv.d.x f16, x8
li x8, 0x19a9c740afb1b32b
fmv.d.x f17, x8
li x8, 0xcd807a0ca3798d68
fmv.d.x f18, x8
li x8, 0x8969373a229d34a7
fmv.d.x f19, x8
li x8, 0xc8f6e011cd281982
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5ce9db7ebcaf37b5
sd x10, 0(x9)
li x10, 0x27060f508e6676c5
sd x10, 8(x9)
li x10, 0xf16878d7dd96fcc0
sd x10, 16(x9)
li x10, 0x2351f752b4e37cb3
sd x10, 24(x9)
li x10, 0x3026e17af67cc3c
sd x10, 32(x9)
li x10, 0x112f99d8aa650c04
sd x10, 40(x9)
li x10, 0xf64da8e8bc88d58e
sd x10, 48(x9)
li x10, 0x9c5c59027c7bf5ec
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
remuw x20, x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1624307656 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1430867340 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x19, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x20, x15, 20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulw x18, x18, x18
c.or x13, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x14, x18
srai x15, x20, 53
fmv.x.d x18, f13
csrrs x14, fflags, x0
c.ebreak
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x13, x18
fround.d f14, f14, rne
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
or x16, x18, x18
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 1(x12)
fence.i
csrrwi x16, dscratch0, 11
li x13, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x13, 23
csrrwi x14, cycle, 14
fmaxm.d f20, f16, f16
csrrs x13, fflags, x0
fence.i
fmin.d f16, f18, f15
csrrs x17, fflags, x0
srl x13, x14, x14
li x18, 8571767464585277054
csrrc x18, cycle, x18
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x15, x17
c.addiw x17, -12
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x19, x15, 7
fmadd.s f15, f19, f17, f17, dyn
csrrs x18, fflags, x0
fminm.d f17, f17, f15
csrrs x20, fflags, x0
fence.i
fcvt.l.d x14, f14, rdn
csrrs x15, fflags, x0
fence.i
fleq.s x17, f18, f15
csrrs x20, fflags, x0
csrrci x13, fcsr, 0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 14(x11)
fence.i
c.addiw x17, 29
addi x20, x19, 165
fltq.s x16, f17, f17
csrrs x19, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x9)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f16, f15, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x18
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x20, x19, x20
fminm.s f18, f18, f19
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x16
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
fnmadd.s f19, f19, f15, f14, dyn
csrrs x14, fflags, x0
fclass.s x13, f13
csrrs x17, fflags, x0
c.addw x14, x15
srliw x16, x19, 31
fmv.w.x f20, x19
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 3
fence.i
fcvtmod.w.d x15, f15, rtz
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x15, x15
fence.i
c.mv x17, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x20, x15
mulhu x14, x17, x14
fdiv.s f14, f20, f13, rmm
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 34
c.sub x13, x15
fsgnj.s f18, f15, f15
csrrs x20, fflags, x0
c.addw x15, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.d f16, f14, f20
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x15, rne
csrrs x13, fflags, x0
c.nop
li x19, 5399676344666011041
csrrs x13, cycle, x19
fence.i
fmax.s f16, f19, f14
csrrs x16, fflags, x0
add x14, x20, x14
fcvt.s.d f20, f15, dyn
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x16, rtz
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x18
csrrs x14, fflags, x0
fcvt.wu.s x15, f15, dyn
csrrs x15, fflags, x0
fmv.w.x f15, x20
csrrs x15, fflags, x0
c.addiw x20, 21
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x15, x13
divu x16, x16, x16
fcvt.d.lu f13, x18, rdn
csrrs x20, fflags, x0
fmaxm.s f19, f14, f17
csrrs x17, fflags, x0
fclass.s x18, f17
csrrs x13, fflags, x0
fcvt.d.w f20, x19
csrrs x15, fflags, x0
remu x20, x14, x18
fsqrt.d f18, f19, rmm
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup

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