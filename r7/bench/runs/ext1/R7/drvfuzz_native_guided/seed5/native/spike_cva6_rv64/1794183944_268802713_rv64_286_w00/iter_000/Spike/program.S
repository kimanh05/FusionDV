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
li x13, 0x7b714f56e08e934e
li x14, 0xea52f0d17ade4314
li x15, 0x557d4538c4c9eb8c
li x16, 0xaa96f35024b7aa97
li x17, 0xcf689cf20b24822f
li x18, 0xe9f03768cf43f4a6
li x19, 0x5858c822c409ea88
li x20, 0xc91a6d22ddf75778
li x8, 0xe30337d3d365aa27
fmv.d.x f13, x8
li x8, 0x485c3784f166c276
fmv.d.x f14, x8
li x8, 0x4ed59ac7ab456984
fmv.d.x f15, x8
li x8, 0xed4c4fc74b52214d
fmv.d.x f16, x8
li x8, 0x473830438dc18712
fmv.d.x f17, x8
li x8, 0x2f26d3fd32c737ed
fmv.d.x f18, x8
li x8, 0x4a23598c979284b4
fmv.d.x f19, x8
li x8, 0x4e198b42356b8c9b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x25ebd04c8c5611de
sd x10, 0(x9)
li x10, 0xaeefa76af386b73a
sd x10, 8(x9)
li x10, 0x376baf7dbb182262
sd x10, 16(x9)
li x10, 0xc9b47fb39c73740f
sd x10, 24(x9)
li x10, 0x95c1f0a23c704c85
sd x10, 32(x9)
li x10, 0xecb534e0d9de97b8
sd x10, 40(x9)
li x10, 0xe6bc1477381ad646
sd x10, 48(x9)
li x10, 0x9b8d2ed42266e4aa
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f14, f13, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
sra x13, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x17, x18
flt.d x16, f14, f14
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x17, x18, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x14, x13
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 7(x11)
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
addi x15, x14, 1370
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 14(x11)
fleq.d x20, f19, f14
csrrs x13, fflags, x0
fmax.d f17, f17, f13
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
subw x16, x20, x19
fcvt.s.wu f14, x15, rtz
csrrs x19, fflags, x0
addi x14, x19, 552
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f17, f16, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x12)
fround.d f20, f14, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi x19, -30
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fmv.x.w x16, f17
csrrs x14, fflags, x0
li x13, -9223372036854775802
csrrs x16, mcause, x13
srl x13, x17, x15
divu x13, x19, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x13
c.subw x15, x15
li x10, 2415919054
fsd f15, 3(x10)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.d f20, f13, f14, f14, rtz
csrrs x19, fflags, x0
subw x17, x16, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x17, 1697
li x20, -1 # SDModel boundary_value: integer boundary operand
c.slli x20, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.wu.d x20, f19, rmm
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x15, x20
mulh x15, x19, x19
fence.tso
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f17, f14, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.s f14, f17, f13, f18, rtz
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 43
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x15, x19, 1714
c.addi16sp sp, 16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x18, rup
csrrs x13, fflags, x0
fmsub.s f14, f13, f16, f15, rmm
csrrs x16, fflags, x0
c.lui x15, 0x15
fmaxm.d f15, f18, f17
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x15, x15, x16
c.ebreak
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 6
fence.i
fsgnjn.s f17, f14, f19
csrrs x15, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x20, x16
fence.tso
fence.i
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 15(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x20, rup
csrrs x20, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.s f13, f15, f17, rne
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 32
fsgnjx.s f14, f20, f16
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x17, x13, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x16, x17, x13
fcvt.s.w f15, x15, rmm
csrrs x13, fflags, x0
c.subw x14, x15
fminm.d f17, f17, f14
csrrs x14, fflags, x0
li x18, 7371683476865022311
csrrc x20, instret, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3930238465 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f14, 3.0
csrrs x19, fflags, x0
divw x17, x18, x19
fence.i
li x15, 385875984919729516
csrrs x18, instret, x15
csrrsi x15, instret, 14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x2, 2415919044
c.lwsp x15, 16(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2241037578 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3603116916 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
divuw x16, x17, x14
fadd.d f14, f13, f15, dyn
csrrs x20, fflags, x0
fence ior, or
li x2, 2415919052
c.swsp x18, 4(sp)
mulhsu x17, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 20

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