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
li x13, 0xd0f05f33a7577d40
li x14, 0xb606192513aadf58
li x15, 0x8aa45b10dd633276
li x16, 0x64e32bf29c3ea32
li x17, 0x942ee9f0b6f5ce51
li x18, 0x72abb79741b3841b
li x19, 0xc3b783780a5d45e1
li x20, 0xd78cb85465d0b188
li x8, 0xb3217c2f22ba27a2
fmv.d.x f13, x8
li x8, 0x2ed11b9f22e9f6cc
fmv.d.x f14, x8
li x8, 0x8ce6fb719021a969
fmv.d.x f15, x8
li x8, 0x56ec816c86da156e
fmv.d.x f16, x8
li x8, 0x4cb5ae435d952130
fmv.d.x f17, x8
li x8, 0x3791a26b0f934665
fmv.d.x f18, x8
li x8, 0x1189fbe54e53956f
fmv.d.x f19, x8
li x8, 0x63612c8f2c69a918
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdacd229f4abf65c
sd x10, 0(x9)
li x10, 0xed78703d9fcc381f
sd x10, 8(x9)
li x10, 0x4558435cf6f1b52a
sd x10, 16(x9)
li x10, 0x4194d7a23571dfac
sd x10, 24(x9)
li x10, 0xcf8bb21592855759
sd x10, 32(x9)
li x10, 0x23c428f0f1432a3e
sd x10, 40(x9)
li x10, 0xa779138171b825d8
sd x10, 48(x9)
li x10, 0x299aad09c79e683e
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
remw x13, x16, x18
li x13, 155946181024197254
csrrc x18, mscratch, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f17, 1.0
csrrs x20, fflags, x0
fence.i
mulw x14, x13, x18
fence.i
fsub.s f13, f16, f17, rtz
csrrs x13, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 15(x12)
c.li x17, 15
li x16, 1 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, -839
fence.i
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 10(x11)
csrrs x18, fflags, x0
li x12, 2415919051
lhu x13, 8(x12)
fence.i
fround.s f14, f18, rmm
csrrs x17, fflags, x0
fcvt.s.w f14, x18, dyn
csrrs x14, fflags, x0
fcvt.d.l f19, x14, rtz
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x9, 2415919064
ld x18, 0(x9)
fsqrt.d f17, f19, dyn
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.d f14, f17, f17, rtz
csrrs x19, fflags, x0
divw x20, x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x20, x16, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 59
csrrci x20, dpc, 15
fence.i
fence.i
fnmsub.s f18, f18, f17, f17, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x13, 1
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x18, x15, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8818330865461179353 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 6782512612060593889 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.d f18, f15, rtz
csrrs x14, fflags, x0
li x20, -7008914001150709671
csrrw x15, instret, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f19, f15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
remw x15, x14, x19
li x10, 2415919066
lh x18, 13(x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x20
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f20, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f19, f19, f13
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fence.i
c.li x14, -13
li x17, 1124151260
csrrs x14, dcsr, x17
c.srli x15, 22
li x2, 2415919052
c.lwsp x16, 12(sp)
li x14, -7493153217590003481
csrrs x16, dscratch1, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, -2
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x20, x14, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x19, x18
fdiv.d f16, f16, f15, rup
csrrs x17, fflags, x0
li x11, 2415919068
c.lw x14, 16(x11)
c.lui x18, 0xfffee
fmv.w.x f14, x20
csrrs x14, fflags, x0
remw x19, x19, x17
li x8, 2415919032
fsw f15, 7(x8)
csrrs x16, fflags, x0
c.li x20, 21
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 27
fround.d f13, f15, rtz
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x20, x16, x14
fli.d f20, 1.25
csrrs x13, fflags, x0
c.srli x15, 38
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x13
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sltiu x15, x20, -1556
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ori x19, x18, 676
fmax.d f18, f16, f17
csrrs x18, fflags, x0
fsgnjn.s f18, f17, f17
csrrs x16, fflags, x0
mulhu x13, x18, x14
c.xor x13, x15
fmul.d f19, f17, f15, rmm
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x16, f18, f15
csrrs x18, fflags, x0
fmax.d f16, f15, f13
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x19, x20, x13
fdiv.d f20, f19, f17, rne
csrrs x19, fflags, x0
c.andi x13, 29
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x17, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 0(x11)
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0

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