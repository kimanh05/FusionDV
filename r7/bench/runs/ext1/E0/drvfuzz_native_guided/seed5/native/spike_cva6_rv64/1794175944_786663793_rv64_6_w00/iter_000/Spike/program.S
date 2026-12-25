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
li x13, 0x3327911f5c6ebe79
li x14, 0xd8a2409fa91eeae0
li x15, 0x1971e15bc38920f5
li x16, 0xab33d18d1b993930
li x17, 0x99438349b5767d8
li x18, 0x8b1edaa8e717cff3
li x19, 0xba2dde5c06139b02
li x20, 0xfd60eb01e6baff6
li x8, 0x55c14eb83327e644
fmv.d.x f13, x8
li x8, 0xeb7ae4ed5aa80910
fmv.d.x f14, x8
li x8, 0x21e0d10b8fbec3e0
fmv.d.x f15, x8
li x8, 0xe1ce2664850fb973
fmv.d.x f16, x8
li x8, 0x23bc51c7bd575640
fmv.d.x f17, x8
li x8, 0x782a2256a88ce13c
fmv.d.x f18, x8
li x8, 0x872816ef18e14ba2
fmv.d.x f19, x8
li x8, 0xe2c81b0dc15895b7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4713cbad380139fe
sd x10, 0(x9)
li x10, 0xe6bd55f4eb46c2c3
sd x10, 8(x9)
li x10, 0x9a905e9e73217068
sd x10, 16(x9)
li x10, 0x1e4b163c3c71ba0e
sd x10, 24(x9)
li x10, 0xe36351afdbc01725
sd x10, 32(x9)
li x10, 0x2390bc357d5fe5f8
sd x10, 40(x9)
li x10, 0xb43f067194c76052
sd x10, 48(x9)
li x10, 0x2cac54b13a1df46d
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
mulh x17, x13, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addi x15, x17, 708
fence.tso
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x20, 9
fcvt.s.w f15, x20, dyn
csrrs x14, fflags, x0
mulhsu x20, x14, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919060
c.lw x13, 12(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -5748868273185541229 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4211905933662775539 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f17, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
fltq.d x13, f15, f18
csrrs x15, fflags, x0
li x13, 3223763233741224161
csrrs x19, time, x13
fclass.d x17, f18
csrrs x20, fflags, x0
li x10, 2415919051
fsd f18, 9(x10)
csrrs x19, fflags, x0
fdiv.s f17, f17, f15, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sra x16, x17, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 130
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x18, fcsr, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.andi x15, -2
li x11, 2415919052
lw x18, 4(x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sra x17, x15, x19
fltq.d x18, f13, f16
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x20, x13, x15
ori x18, x17, 1679
fmax.s f15, f20, f15
csrrs x15, fflags, x0
addi x17, x20, 111
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, rne
csrrs x13, fflags, x0
li x12, 2415919069
lbu x18, 10(x12)
fmaxm.s f16, f13, f17
csrrs x18, fflags, x0
mulw x15, x16, x20
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x19, x14
li x11, 2415919038
lw x16, 1(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.lu f15, x15, rtz
csrrs x13, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f13, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x16, x20
fence.i
fcvt.s.l f13, x19, dyn
csrrs x20, fflags, x0
fmaxm.s f18, f19, f14
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x19, x14
c.or x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.d f13, f13, f16, rup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x20, x13, 1107
li x13, 8985843939876281894
csrrw x15, mscratch, x13
c.or x15, x13
fnmadd.s f20, f16, f15, f20, dyn
csrrs x19, fflags, x0
fminm.d f13, f16, f13
csrrs x19, fflags, x0
slliw x18, x18, 2
li x12, 2415919047
c.ld x15, 8(x12)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
c.sub x14, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.slli x13, 30
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x10)
fence.i
fmv.w.x f14, x15
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f14, f18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.ebreak
fsgnjn.d f19, f14, f15
csrrs x19, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 6(x12)
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x19, x19
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x13
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f14, f17, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulh x13, x16, x17
fsgnjx.d f20, f17, f18
csrrs x19, fflags, x0
li x15, 20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x18, fflags, x15
mulw x14, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919063
sw x14, 8(x9)
remuw x19, x15, x16
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 10(x9)
c.li x13, 8
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
sraw x18, x14, x15
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0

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