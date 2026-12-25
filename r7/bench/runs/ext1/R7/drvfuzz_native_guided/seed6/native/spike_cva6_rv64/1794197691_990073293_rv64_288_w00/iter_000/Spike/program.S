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
li x13, 0x26c6260cad0f1ce5
li x14, 0x6e26212a0a7c965f
li x15, 0x42b21b1a9e7ebea7
li x16, 0x8fad2aaaeb36690f
li x17, 0xa941a1df4e5c2921
li x18, 0xcbb19e2751e98eea
li x19, 0xfb30cede7d7078ff
li x20, 0x3b8cf626a029f249
li x8, 0xc608b3b8465dc3d9
fmv.d.x f13, x8
li x8, 0xc2c18efe3344ff02
fmv.d.x f14, x8
li x8, 0xccf4c0bdfd41b60e
fmv.d.x f15, x8
li x8, 0xf07030754576eb54
fmv.d.x f16, x8
li x8, 0x3927d87581235047
fmv.d.x f17, x8
li x8, 0xb08d3ddaf25cff3d
fmv.d.x f18, x8
li x8, 0x395f27d0c5776ef5
fmv.d.x f19, x8
li x8, 0x3e2b967051d6b77c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x67cb4ee35f5b5d89
sd x10, 0(x9)
li x10, 0x72ab5b1f614e042f
sd x10, 8(x9)
li x10, 0x85a3f79939aed961
sd x10, 16(x9)
li x10, 0xe60fe967839893c0
sd x10, 24(x9)
li x10, 0xf3ae55952a70d337
sd x10, 32(x9)
li x10, 0xe72d2af861281cc4
sd x10, 40(x9)
li x10, 0x9fd7857cbcdaea61
sd x10, 48(x9)
li x10, 0xcd201405ed2ea776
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
mulhu x14, x17, x14
c.sub x13, x14
fence.i
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 9(x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x15, x20, x15
fltq.s x16, f13, f13
csrrs x13, fflags, x0
fsgnjx.d f16, f16, f19
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x19, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f16, f13, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x18, x19, x20
mulhsu x13, x19, x17
c.subw x14, x14
li x2, 2415919067
c.swsp x14, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x13, x15, -1201
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x18
csrrs x14, fflags, x0
fsub.d f16, f16, f18, rdn
csrrs x20, fflags, x0
c.nop
li x2, 2415919064
c.sdsp x14, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.x.w x19, f19
csrrs x13, fflags, x0
fence.i
li x11, 2415919067
lhu x13, 6(x11)
fsgnj.s f18, f17, f20
csrrs x16, fflags, x0
c.add x14, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fcvt.s.w f20, x13, rdn
csrrs x15, fflags, x0
li x11, 2415919063
fsd f18, 11(x11)
csrrs x19, fflags, x0
c.ebreak
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x18
fence.i
li x14, -416951142329376340
csrrc x18, dpc, x14
fence.i
fence.i
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x20, x14, x19
c.lui x17, 0x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x15, x20
li x8, 2415919050
fsw f20, 12(x8)
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f18, f13, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.d x13, f13
csrrs x19, fflags, x0
fsgnjn.d f20, f14, f17
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x20, x18, 4
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
addw x17, x17, x19
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
slt x19, x18, x19
divuw x14, x17, x19
fcvtmod.w.d x16, f14, rtz
csrrs x19, fflags, x0
c.lui x19, 0xfffe8
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
csrrci x15, mtval2, 5
fsgnjx.s f14, f17, f18
csrrs x19, fflags, x0
fcvt.s.l f18, x18, rne
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x14, rtz
csrrs x13, fflags, x0
fsqrt.s f17, f14, dyn
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.s x18, f15, rne
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.s f15, f17, f17
csrrs x15, fflags, x0
fcvt.lu.d x14, f15, dyn
csrrs x20, fflags, x0
fcvt.d.w f20, x19
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x12)
fle.d x14, f15, f15
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x17, x19
li x10, 2415919043
c.ld x15, 8(x10)
c.lui x15, 0xfffef
li x19, 1141416780
csrrw x17, dcsr, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x16
fminm.d f13, f19, f14
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x18
sltu x17, x13, x19
divuw x14, x19, x14
c.subw x13, x14
sraiw x13, x14, 29
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x16
fence.i
fcvt.w.d x19, f18, rne
csrrs x16, fflags, x0
srli x17, x15, 22
sub x13, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -6744170061815628859 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3750474932902050658 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f13, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x16, x14
fence.i
csrrci x17, dscratch1, 30
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.s x20, f20, rne
csrrs x19, fflags, x0
fmul.s f15, f15, f17, rup
csrrs x16, fflags, x0
xori x13, x15, 293
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 1(x12)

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