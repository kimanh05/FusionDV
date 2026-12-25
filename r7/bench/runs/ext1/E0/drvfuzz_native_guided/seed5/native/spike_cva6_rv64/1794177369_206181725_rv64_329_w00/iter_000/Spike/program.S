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
li x13, 0xd979f6c65e6b84db
li x14, 0x346df9897042fd4c
li x15, 0x6a77067719728663
li x16, 0x97d59df748349c9e
li x17, 0x62a9b38b45899f04
li x18, 0xaf2b3be948eb4bd3
li x19, 0x1e0e579e5cd6d8c1
li x20, 0x17a6a3d5ca0f7be1
li x8, 0xbc674b57099433e3
fmv.d.x f13, x8
li x8, 0x1bd15b18cf398687
fmv.d.x f14, x8
li x8, 0xc32965641339902
fmv.d.x f15, x8
li x8, 0xd5cc72d3b24ba7b3
fmv.d.x f16, x8
li x8, 0x8120021c65eb7c65
fmv.d.x f17, x8
li x8, 0x38cd309e078eebcc
fmv.d.x f18, x8
li x8, 0x58e93bf398c8ede5
fmv.d.x f19, x8
li x8, 0x3746e94e5ec5b0a3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf290d2d58bcf5a8a
sd x10, 0(x9)
li x10, 0x9e85d4549b8c9a0c
sd x10, 8(x9)
li x10, 0xc2480dcae8a15c84
sd x10, 16(x9)
li x10, 0xeae3033bb0718908
sd x10, 24(x9)
li x10, 0x7bb1cb7efbce3c95
sd x10, 32(x9)
li x10, 0x518898c78e951ff7
sd x10, 40(x9)
li x10, 0x62721e1f71f1102e
sd x10, 48(x9)
li x10, 0xe788edb32729a856
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x18, -1427999288728571806
csrrw x13, instret, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x17
csrrs x19, fflags, x0
mul x18, x18, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x13, x13, x16
fsgnj.s f16, f18, f13
csrrs x18, fflags, x0
fence.i
fltq.s x14, f17, f15
csrrs x13, fflags, x0
fle.s x18, f15, f13
csrrs x14, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 9(x12)
fence.i
fence.i
slliw x15, x18, 30
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x20
fmin.s f13, f20, f15
csrrs x16, fflags, x0
csrrwi x13, cycle, 17
fsgnjx.s f14, f15, f13
csrrs x13, fflags, x0
fence.i
c.mv x13, x15
sraiw x13, x19, 25
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fcvt.l.d x19, f18, rdn
csrrs x18, fflags, x0
sraw x17, x19, x20
c.addw x13, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x17
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x20
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fcvt.w.d x15, f17, rtz
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x14, 1264
c.li x14, 6
fcvt.w.d x15, f13, dyn
csrrs x13, fflags, x0
fmaxm.s f15, f14, f19
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x18
fminm.d f13, f18, f18
csrrs x15, fflags, x0
fmadd.d f16, f14, f14, f19, rmm
csrrs x20, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 3(x11)
csrrs x15, fflags, x0
c.andi x14, -7
sltu x17, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsqrt.s f18, f17, rmm
csrrs x20, fflags, x0
fmaxm.d f19, f14, f16
csrrs x15, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 6(x9)
li x8, 2415919047
ld x15, 4(x8)
mulw x16, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 0(x9)
fmsub.s f13, f17, f19, f17, rne
csrrs x19, fflags, x0
fleq.s x16, f14, f20
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x17, x15, x18
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 12(x12)
csrrs x16, fflags, x0
c.or x13, x14
fltq.s x18, f17, f18
csrrs x13, fflags, x0
c.nop
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 1(x11)
csrrs x18, fflags, x0
li x19, 1907246285518684854
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x19, mscratch, x19
fence.i
fltq.d x19, f14, f16
csrrs x20, fflags, x0
fence.i
fmv.x.d x15, f13
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x11)
c.lui x13, 0xb
srliw x16, x14, 17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x19, x13, x19
li x9, 2415919039
c.lw x14, 16(x9)
c.lui x15, 0xffff2
fmsub.s f16, f15, f20, f15, dyn
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x16, 14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x16
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 4(sp)
fcvt.lu.d x16, f17, dyn
csrrs x19, fflags, x0
rem x14, x17, x14
fmax.s f14, f16, f13
csrrs x17, fflags, x0
divw x14, x13, x14
remw x18, x16, x14
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2063184797451308855
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x13, mscratch, x20
fli.s f15, 0.3125
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.s f19, f18, f16, rdn
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x16
csrrwi x18, dscratch0, 15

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