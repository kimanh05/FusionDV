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
li x13, 0x6b3450b5a83d4191
li x14, 0x231a06914889f035
li x15, 0xa3e03124394b165
li x16, 0x3044258faa074c7e
li x17, 0x21a71c157539621b
li x18, 0xdb2d460962833618
li x19, 0xf084077805b94718
li x20, 0x3e5f6f8f6ca8ac25
li x8, 0x27cfa72f73c97f13
fmv.d.x f13, x8
li x8, 0x35d27a26a2a83663
fmv.d.x f14, x8
li x8, 0x4485ff6d53cb40f7
fmv.d.x f15, x8
li x8, 0xf44ce595daded3a
fmv.d.x f16, x8
li x8, 0x23013fa2c55b5ae7
fmv.d.x f17, x8
li x8, 0x728feba6e3c572b
fmv.d.x f18, x8
li x8, 0xe949ba1d2f004aff
fmv.d.x f19, x8
li x8, 0x9b46f5926926dd1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x30a13237f6148cb2
sd x10, 0(x9)
li x10, 0x2062edf05893bd44
sd x10, 8(x9)
li x10, 0x7c098519dad330cf
sd x10, 16(x9)
li x10, 0xe1bd92f22cb43548
sd x10, 24(x9)
li x10, 0x57eb84456bb5950f
sd x10, 32(x9)
li x10, 0xc718f6f6384b9690
sd x10, 40(x9)
li x10, 0xeabb451d561e1032
sd x10, 48(x9)
li x10, 0x7340a84ebadf0ef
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
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x12)
fsqrt.s f19, f18, dyn
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x15, dyn
csrrs x20, fflags, x0
fmv.d.x f17, x20
csrrs x14, fflags, x0
c.sub x14, x13
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x19, x15
fleq.s x15, f17, f17
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x19, x18
mulhu x13, x17, x18
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x11)
li x9, 2415919035
sd x20, 10(x9)
fence.i
c.lui x16, 0xfffee
fleq.d x16, f20, f14
csrrs x14, fflags, x0
fleq.s x13, f18, f13
csrrs x19, fflags, x0
fence.i
fcvt.wu.d x15, f20, rne
csrrs x16, fflags, x0
fmv.x.w x14, f14
csrrs x18, fflags, x0
sllw x19, x19, x18
li x10, 2415919048
sb x20, 1(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x15, x13, x20
c.add x18, x19
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x17, x14
fcvt.d.lu f15, x13, rdn
csrrs x13, fflags, x0
c.ebreak
csrrci x18, instret, 0
div x15, x19, x16
fence.i
sltu x18, x14, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x13, x13, x16
fminm.s f17, f16, f19
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x15, x17
remuw x19, x14, x16
fdiv.d f19, f15, f18, rdn
csrrs x20, fflags, x0
li x2, 2415919037
c.swsp x18, 4(sp)
fnmsub.s f16, f16, f17, f13, rtz
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x16, x14, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x17, x17, 0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x14, x18
divw x14, x19, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x16, x16, 39
fmax.s f19, f15, f17
csrrs x18, fflags, x0
sra x18, x13, x16
fence rw, r
fence iorw, r
fmaxm.d f14, f16, f14
csrrs x15, fflags, x0
fsub.d f19, f20, f14, rdn
csrrs x18, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 14(x12)
remu x14, x13, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3337944451 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3194381151 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x14, x14, 24
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
addiw x17, x15, -563
fence o, w
li x8, 2415919045
lbu x18, 5(x8)
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, dyn
csrrs x20, fflags, x0
fmv.d.x f13, x15
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 533568777 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3735902867 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f17, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
divw x15, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x13, dscratch0, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x13
remw x13, x20, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.w x16, f20
csrrs x18, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x18, rtz
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x17, x18
c.nop
fnmadd.d f20, f13, f17, f17, rtz
csrrs x15, fflags, x0
li x8, 2415919040
c.ld x15, 16(x8)
fence.i
li x11, 2415919066
fld f17, 15(x11)
csrrs x19, fflags, x0
c.srli x14, 1
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
c.lui x20, 0xfffe5
c.li x20, 15
fmin.d f20, f13, f16
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f18, f18, f13
csrrs x15, fflags, x0
fmaxm.s f15, f16, f15
csrrs x13, fflags, x0
fmadd.d f15, f19, f17, f13, rne
csrrs x18, fflags, x0
c.mv x13, x13
fence.i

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