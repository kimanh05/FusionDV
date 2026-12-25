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
li x13, 0x5b0b8f9197289bc9
li x14, 0x22c420d494f43ce1
li x15, 0x5e04c56329a5ac0e
li x16, 0xfcee4024760c8a94
li x17, 0xb269905f62a90c2b
li x18, 0x5ac66ba08c19bbd3
li x19, 0x1df8e1b081cea8b3
li x20, 0x151f7fbd0057cd7b
li x8, 0xf8eddaf4205bc1df
fmv.d.x f13, x8
li x8, 0x10dfa7ac9c69f990
fmv.d.x f14, x8
li x8, 0x75259b362b7a740
fmv.d.x f15, x8
li x8, 0x103141392258e281
fmv.d.x f16, x8
li x8, 0x6bcf9d65de71d226
fmv.d.x f17, x8
li x8, 0x9242873eeccb4cee
fmv.d.x f18, x8
li x8, 0x5758e2247ac550e3
fmv.d.x f19, x8
li x8, 0x5912bb798f87ef12
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4a6b0c6186428a69
sd x10, 0(x9)
li x10, 0x6d1e7fad28fbd9fe
sd x10, 8(x9)
li x10, 0xcb35fd9e668f0b7b
sd x10, 16(x9)
li x10, 0x5ab925dea2929853
sd x10, 24(x9)
li x10, 0xd4f8fa9e46c1c23a
sd x10, 32(x9)
li x10, 0x8040e6f82620721b
sd x10, 40(x9)
li x10, 0xcba180dec95d3d1e
sd x10, 48(x9)
li x10, 0x1cd923d7a1e7bd45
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
flt.s x18, f16, f19
csrrs x20, fflags, x0
fli.d f15, 2.0
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.xor x15, x13
rem x18, x15, x15
fnmsub.d f20, f16, f14, f14, rmm
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addiw x17, 23
fence.i
fence.i
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 16(x9)
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x17, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x17, x15, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x16
csrrs x17, fflags, x0
feq.d x13, f17, f13
csrrs x15, fflags, x0
fminm.d f20, f16, f17
csrrs x17, fflags, x0
c.addw x15, x15
csrrci x16, frm, 4
div x17, x17, x19
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2582485455 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2097890255 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f15, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f14, 0.5
csrrs x18, fflags, x0
fltq.d x17, f20, f13
csrrs x15, fflags, x0
fsqrt.s f16, f15, rup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
remuw x14, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.d f17, f13, f14, rne
csrrs x18, fflags, x0
fltq.d x15, f15, f17
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x18, rdn
csrrs x20, fflags, x0
li x13, 4
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x18, frm, x13
fminm.s f18, f14, f19
csrrs x17, fflags, x0
fleq.d x16, f19, f17
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slli x17, x20, 60
c.mv x13, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x18, fflags, x0
mulhsu x14, x20, x16
c.subw x15, x15
fcvt.d.s f20, f15
csrrs x20, fflags, x0
sltu x20, x18, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addw x13, x19, x18
c.andi x15, -20
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x15
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x9)
fcvt.wu.d x16, f20, rtz
csrrs x15, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x10)
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x18, x13
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919053
c.ldsp x14, 8(sp)
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 15(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fcvt.w.d x19, f18, rup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 33
andi x19, x20, -1919
sll x15, x19, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2375105401235596645 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -1122291298643282245 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x19, x20
fence.i
fround.s f17, f17, rne
csrrs x18, fflags, x0
c.addw x13, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
li x2, 2415919068
c.ldsp x16, 0(sp)
fcvt.w.s x15, f15, rtz
csrrs x15, fflags, x0
li x18, 3309830217450613416
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x18, dpc, x18
fence.i
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x13, x20, 28
div x18, x17, x19
fmaxm.s f14, f18, f19
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f19, f15, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x16, dyn
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x13
csrrs x18, fflags, x0
li x8, 2415919038
sh x19, 13(x8)
li x12, 2415919068
c.lw x15, 8(x12)
fminm.d f16, f13, f18
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
addw x13, x13, x19
fnmsub.d f13, f13, f15, f16, rtz
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f15, f18, rne # Post data-sensitive cleanup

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