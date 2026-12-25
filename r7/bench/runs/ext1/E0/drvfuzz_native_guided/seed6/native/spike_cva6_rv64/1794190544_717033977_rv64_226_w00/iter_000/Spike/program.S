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
li x13, 0x534b70e95680a66e
li x14, 0x8536219f8a1f1c35
li x15, 0x59700346d833275
li x16, 0x476193e673400da5
li x17, 0x290324d32344e107
li x18, 0x521c568f610c111c
li x19, 0x7aa707486088a4f1
li x20, 0xc68e877ca5d8a20c
li x8, 0xf61a6079359663aa
fmv.d.x f13, x8
li x8, 0x3d19434d11cdc8f8
fmv.d.x f14, x8
li x8, 0x70cbc71a5d9dd6bc
fmv.d.x f15, x8
li x8, 0xdffd3fcd2bc5b1c5
fmv.d.x f16, x8
li x8, 0xc86fa49636bc32be
fmv.d.x f17, x8
li x8, 0x9f0434a889d7cea1
fmv.d.x f18, x8
li x8, 0x8fb7a568e7e14772
fmv.d.x f19, x8
li x8, 0xbb11bedd929ff198
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4d4fef339d79d53a
sd x10, 0(x9)
li x10, 0x58c1a44de344bdb1
sd x10, 8(x9)
li x10, 0x5afff13405290723
sd x10, 16(x9)
li x10, 0x94e9ad0275883b81
sd x10, 24(x9)
li x10, 0x6f0e49893aadb8f2
sd x10, 32(x9)
li x10, 0x1d3e4878f59fbab1
sd x10, 40(x9)
li x10, 0x6e83d8fd3b0ba841
sd x10, 48(x9)
li x10, 0x2eaba61c51c89ca1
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
fleq.s x17, f16, f19
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f16, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x18, 0x1b
fsgnjx.s f15, f18, f17
csrrs x17, fflags, x0
li x12, 2415919050
c.sd x13, 16(x12)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f14, f20, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 14
csrrc x13, fflags, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divw x15, x19, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x18
csrrci x19, mtval, 25
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x13, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x15, rup
csrrs x13, fflags, x0
fadd.d f18, f17, f19, rdn
csrrs x20, fflags, x0
li x11, 2415919047
fsw f17, 7(x11)
csrrs x19, fflags, x0
c.slli x13, 20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 947111449320408577 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x19, x19
sraiw x15, x20, 29
li x15, -6840593124640910129
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x18, mscratch, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x18, 30
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f18, f15, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 2(x9)
fli.d f13, 0x1.0p-7
csrrs x17, fflags, x0
fltq.s x13, f13, f15
csrrs x14, fflags, x0
fmul.d f15, f14, f18, rne
csrrs x14, fflags, x0
li x12, 2415919070
fld f17, 5(x12)
csrrs x14, fflags, x0
fadd.d f18, f20, f14, rtz
csrrs x15, fflags, x0
li x11, 2415919059
fsw f16, 16(x11)
csrrs x17, fflags, x0
fminm.d f14, f16, f18
csrrs x14, fflags, x0
li x15, 1335288436607153113
csrrc x20, dscratch0, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x15
mulw x16, x20, x19
li x2, 2415919050
c.ldsp x15, 16(sp)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x13, x20
fcvt.wu.d x20, f13, dyn
csrrs x13, fflags, x0
fcvt.d.s f19, f16
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
andi x13, x16, 1540
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
fsub.s f13, f19, f13, rup
csrrs x17, fflags, x0
fence.i
fence.i
slt x13, x20, x17
li x9, 2415919045
sb x19, 12(x9)
c.srli x15, 31
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, rdn
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, -9
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
fnmsub.d f15, f16, f16, f16, rdn
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x20, x18, -1454
fmv.x.d x15, f19
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f18, f17, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -4926404583984303519
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrc x15, mtval, x18
slli x14, x17, 33
fcvt.w.s x16, f17, dyn
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x14, x13
fence.i
fence.i
c.li x20, 1
li x12, 2415919032
c.sd x15, 8(x12)
fcvt.s.l f16, x20, rdn
csrrs x15, fflags, x0
mulw x16, x18, x15
c.or x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x15, x13, 210
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x16
fence.i
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 13(x8)
fli.s f16, 16.0
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x19
fmv.w.x f20, x13
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x19
fence.i
fence.i
fminm.s f19, f16, f15
csrrs x19, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 12(x8)
li x14, 687563686921895763
csrrw x20, mtval, x14
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x16, x14
fadd.s f15, f14, f17, dyn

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