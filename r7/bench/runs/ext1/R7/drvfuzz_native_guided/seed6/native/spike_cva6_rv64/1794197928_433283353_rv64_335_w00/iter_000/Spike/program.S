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
li x13, 0x61ba2eac99cf6893
li x14, 0x24b345178318cc74
li x15, 0x5926105e9aa3e373
li x16, 0x1569c46922f6ab16
li x17, 0xd01e59c093851fb1
li x18, 0x8226878b9e097ba2
li x19, 0x5ae92b4531b2b18e
li x20, 0xd71a9655b383f909
li x8, 0x4aa053c1c3840ef4
fmv.d.x f13, x8
li x8, 0x70c40daad7c1fa18
fmv.d.x f14, x8
li x8, 0x5bbd5c1003491b31
fmv.d.x f15, x8
li x8, 0x7654f5c1a58d7c6c
fmv.d.x f16, x8
li x8, 0x57ac714d0d60c75e
fmv.d.x f17, x8
li x8, 0x371f15aa755a11fd
fmv.d.x f18, x8
li x8, 0xe3fc7adec911124f
fmv.d.x f19, x8
li x8, 0xb25de6c8262d3fab
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x55d78e539dca892a
sd x10, 0(x9)
li x10, 0x31b079da9c99116c
sd x10, 8(x9)
li x10, 0xc82ca628c9bad778
sd x10, 16(x9)
li x10, 0xf59846c79bbcbe11
sd x10, 24(x9)
li x10, 0xb7ba84ced10bf96
sd x10, 32(x9)
li x10, 0xb186d21748be9de8
sd x10, 40(x9)
li x10, 0xbb2e8f32bb4525bd
sd x10, 48(x9)
li x10, 0xb6acc4c4cea410d2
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
csrrwi x15, instret, 0
fround.d f13, f19, dyn
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x13, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x17, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 6(x9)
fle.s x17, f20, f16
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x17, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
and x16, x14, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remuw x18, x20, x17
mulw x17, x15, x17
div x13, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
rem x14, x18, x15
li x2, 2415919058
c.sdsp x14, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhu x19, x20, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x13, x13
fli.s f13, 0.75
csrrs x15, fflags, x0
lui x18, 991232
li x10, 2415919053
fsw f13, 6(x10)
csrrs x13, fflags, x0
fence.i
fcvt.lu.s x16, f13, rmm
csrrs x20, fflags, x0
fence.i
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 1(x8)
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x19, rtz
csrrs x17, fflags, x0
fcvt.lu.s x17, f17, rdn
csrrs x19, fflags, x0
fmsub.d f15, f15, f19, f19, rmm
csrrs x17, fflags, x0
fsqrt.d f14, f20, rdn
csrrs x16, fflags, x0
c.lui x17, 0xfffe6
fence.i
li x9, 2415919056
c.lw x14, 8(x9)
fcvt.s.wu f15, x16, rne
csrrs x15, fflags, x0
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x18, x16, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x17
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919060
lw x17, 3(x12)
fmv.x.w x14, f19
csrrs x17, fflags, x0
li x11, 2415919049
ld x13, 6(x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x20, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x14, rdn
csrrs x17, fflags, x0
addi x18, x20, -1046
fence.i
fcvt.lu.d x20, f20, rne
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x14, rup
csrrs x16, fflags, x0
c.srli x13, 15
and x18, x17, x18
rem x19, x13, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, dyn
csrrs x17, fflags, x0
li x10, 2415919055
sh x15, 4(x10)
c.addi x15, -14
div x20, x17, x15
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.w f14, x13
csrrs x19, fflags, x0
fli.s f14, -1.0
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 9
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f19, f16, f17, rtz
csrrs x17, fflags, x0
fmul.d f14, f19, f16, dyn
csrrs x17, fflags, x0
fence.i
fsgnjn.d f16, f17, f18
csrrs x13, fflags, x0
fcvt.s.d f16, f18, rmm
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 0(x10)
li x10, 2415919066
c.ld x15, 0(x10)
fminm.s f20, f13, f14
csrrs x16, fflags, x0
fminm.s f17, f18, f15
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 50
fence.i
fence.i
mulhsu x15, x18, x18
andi x13, x20, -1361
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
srl x20, x18, x20
li x2, 2415919072
c.lwsp x15, 8(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
or x19, x14, x20
li x9, 2415919047
fsd f17, 3(x9)
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x13, fflags, x0
fmaxm.d f16, f19, f13
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addiw x17, 10
fmaxm.s f17, f13, f14
csrrs x15, fflags, x0
lui x17, 151552
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 9(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f19, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand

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