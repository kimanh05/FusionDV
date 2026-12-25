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
li x13, 0x40f7a386ddca0cbc
li x14, 0xaf7597bcf7430a76
li x15, 0x32dd0c86647f8e87
li x16, 0x486709e5f5632dd2
li x17, 0xd22176634960b715
li x18, 0xfde19f5a48431f69
li x19, 0x95d2e39f70d6d8cf
li x20, 0x4806bf456af89c96
li x8, 0x7e660700a9d57c0
fmv.d.x f13, x8
li x8, 0x8ff25ba3da4a72b2
fmv.d.x f14, x8
li x8, 0xf153164a8830f2a5
fmv.d.x f15, x8
li x8, 0xa56cab173433c6c1
fmv.d.x f16, x8
li x8, 0xc7958e49e13ae5d6
fmv.d.x f17, x8
li x8, 0xbf7bc11b53419b65
fmv.d.x f18, x8
li x8, 0x43a6d4c648af1ca5
fmv.d.x f19, x8
li x8, 0xce271e5c49c31122
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x38e1f4f33f39b325
sd x10, 0(x9)
li x10, 0x9b12ea1b03758e4
sd x10, 8(x9)
li x10, 0x92b3e6b313eff2f8
sd x10, 16(x9)
li x10, 0xb35cbe5c2c465c5a
sd x10, 24(x9)
li x10, 0xc3474c92fd8c1a60
sd x10, 32(x9)
li x10, 0x9ac1af01bb07c402
sd x10, 40(x9)
li x10, 0xb92edea6a8aa57d
sd x10, 48(x9)
li x10, 0xd448db6e8088f261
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
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 13(x11)
fnmsub.s f15, f15, f15, f15, rtz
csrrs x16, fflags, x0
fence rw, r
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 7(x10)
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
ori x19, x14, -1259
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x16, x13, x19
addiw x20, x19, 970
fcvt.w.d x16, f17, rne
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.s f14, f17, f19, rmm
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
addi x14, x13, -1227
fsgnjx.s f19, f13, f20
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x13, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x15
csrrwi x19, frm, 13
fence.i
fleq.s x13, f19, f18
csrrs x20, fflags, x0
remw x18, x13, x17
fmsub.s f13, f14, f13, f16, dyn
csrrs x18, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 0(sp)
fli.s f20, 256.0
csrrs x17, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addw x13, x15
subw x15, x18, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x16
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.slli x19, 45
fmsub.s f20, f20, f18, f18, dyn
csrrs x18, fflags, x0
fence.i
slli x13, x16, 44
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x15, x15
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f18, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
fleq.d x15, f15, f14
csrrs x14, fflags, x0
fence.i
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 2(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f20, f17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
froundnx.d f13, f18, dyn
csrrs x14, fflags, x0
csrrci x20, fflags, 20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
c.add x15, x20
fcvt.s.lu f14, x17, rdn
csrrs x16, fflags, x0
mulhu x18, x15, x18
fle.d x17, f15, f14
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.w f19, x18
csrrs x14, fflags, x0
fence.i
c.srai x13, 29
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sraw x13, x18, x20
slliw x19, x14, 13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -6446835161108454320 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2601615399894234753 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f20, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f16, f14, f17, f20, rup
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x14, x14
fence iorw, ir
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x14, x17
fence.i
fdiv.d f14, f16, f13, dyn
csrrs x20, fflags, x0
fsub.s f14, f17, f20, rne
csrrs x20, fflags, x0
c.andi x14, -14
fsgnjx.s f18, f16, f18
csrrs x14, fflags, x0
fmax.s f18, f20, f14
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1903344944 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2123312835 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f20, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
addiw x13, x19, -1927
fence.i
fence.i
fltq.d x15, f15, f16
csrrs x14, fflags, x0
li x11, 2415919053
sh x19, 4(x11)
fmaxm.d f15, f18, f18
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x20, fflags, x0
fcvtmod.w.d x17, f17, rtz
csrrs x20, fflags, x0
fcvt.s.d f13, f14, rup
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x20, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x18, x17, x16
remuw x16, x16, x17
srli x19, x17, 23
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x17, x16
mulhu x13, x14, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
rem x17, x20, x13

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