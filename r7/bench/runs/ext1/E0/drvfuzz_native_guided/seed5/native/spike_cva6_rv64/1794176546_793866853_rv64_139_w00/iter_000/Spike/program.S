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
li x13, 0xcfd728e2ee543ade
li x14, 0xa6092cb1821475b4
li x15, 0x47463eb578cf554a
li x16, 0x5d7c532ab5f35faf
li x17, 0x5c5f12ada0e394b2
li x18, 0x3251acb3ff8f3c59
li x19, 0xbdddb5186a78109e
li x20, 0xe514fd4db9a050f7
li x8, 0x2f0b5344d1471ed2
fmv.d.x f13, x8
li x8, 0x6f02555e192d28fa
fmv.d.x f14, x8
li x8, 0x44aff6179b21c684
fmv.d.x f15, x8
li x8, 0xc7b8c63d73ed9595
fmv.d.x f16, x8
li x8, 0xd6c2fdd4f3128c40
fmv.d.x f17, x8
li x8, 0x81471dc1e7b566ae
fmv.d.x f18, x8
li x8, 0xf886da3d6e3529ff
fmv.d.x f19, x8
li x8, 0x550e8c52a7ce8499
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcafdcd20c5c20ac1
sd x10, 0(x9)
li x10, 0x6fe726604ccc38d
sd x10, 8(x9)
li x10, 0x4963b560b28e1e6f
sd x10, 16(x9)
li x10, 0xfe14e7f311338bfd
sd x10, 24(x9)
li x10, 0x17406ca8bbdfa049
sd x10, 32(x9)
li x10, 0x9cb0db289948e597
sd x10, 40(x9)
li x10, 0x9e616ee730007a8d
sd x10, 48(x9)
li x10, 0x62f6bad95b533641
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
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x20, x15
fadd.s f18, f16, f19, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.s f18, f17, f20, rmm
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x16, x13
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2415919037
sd x14, 15(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x18, x13, x13
flt.d x16, f19, f17
csrrs x14, fflags, x0
fence.i
csrrsi x20, cycle, 9
li x19, 950752706274941204
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x13, dpc, x19
li x2, 2415919066
c.ldsp x15, 0(sp)
li x11, 2415919033
c.sw x14, 12(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
fnmadd.d f15, f20, f20, f16, rne
csrrs x18, fflags, x0
remuw x15, x18, x15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
sra x20, x18, x17
mul x19, x15, x20
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x15, x13
fence.i
fcvt.lu.s x19, f15, rup
csrrs x16, fflags, x0
csrrwi x19, mtval, 26
fmv.x.w x15, f16
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fleq.s x17, f15, f18
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x15, fflags, x0
fence.i
fcvt.s.wu f16, x19, rne
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x14, rtz
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x17, rtz
csrrs x13, fflags, x0
li x11, 2415919064
c.sw x13, 0(x11)
fcvt.w.s x13, f15, rdn
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x15, x19, x20
fadd.s f15, f19, f18, rne
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f14, f16, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032
c.sd x15, 16(x9)
li x20, 1
csrrc x15, fcsr, x20
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x16, x18
add x13, x15, x15
fcvt.lu.d x19, f13, rmm
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x13, x20
li x12, 2415919039
c.ld x15, 8(x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x14
fminm.s f13, f20, f20
csrrs x17, fflags, x0
c.nop
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x20
fmaxm.d f14, f15, f18
csrrs x16, fflags, x0
c.ebreak
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x16, 23
fmv.x.w x16, f13
csrrs x14, fflags, x0
c.ebreak
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -27
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x16, rmm
csrrs x19, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 11(x11)
csrrs x13, fflags, x0
mulhu x20, x15, x20
c.and x15, x15
csrrci x13, mcause, 15
addiw x15, x19, 1825
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.s f17, f16, f16, rup
csrrs x17, fflags, x0
li x17, 2349270430964575940
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x16, dpc, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f17, f20, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.d x13, f15, rup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
subw x17, x17, x16
li x17, 8479194388437428915
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x19, mscratch, x17
fence.i
csrrci x20, dcsr, 22
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f17, f13, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x13, x16, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 12(x9)
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x20
csrrs x18, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 13(x9)
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f17, f16, f15
csrrs x13, fflags, x0
rem x13, x19, x15
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 11(x8)
remw x13, x15, x20
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 9
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x14, 0x1d
fcvt.s.w f15, x20, rne
csrrs x15, fflags, x0
sltiu x18, x13, 1382
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x10)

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