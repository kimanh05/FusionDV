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
li x13, 0xd74120264ebf7834
li x14, 0x83e88af04f8b1669
li x15, 0x88076e77ea5ef6e6
li x16, 0x2faf945ecf9d98d8
li x17, 0xab285a8c7ab799
li x18, 0x8071f5457974bcfa
li x19, 0xd2b09a34fabea5e4
li x20, 0x4587cf379f6db7db
li x8, 0x78a21ad22af7852a
fmv.d.x f13, x8
li x8, 0x2a228465f0cf9cc6
fmv.d.x f14, x8
li x8, 0xb7a1102187b15e71
fmv.d.x f15, x8
li x8, 0xf245f6c6f2490a1f
fmv.d.x f16, x8
li x8, 0xff95fc7032521cf4
fmv.d.x f17, x8
li x8, 0xd51c1fd8d4a3a09e
fmv.d.x f18, x8
li x8, 0xc8df66527bfa823
fmv.d.x f19, x8
li x8, 0xa5d3a7921512539e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe22e260a4a65029e
sd x10, 0(x9)
li x10, 0x59f9594969e00ec0
sd x10, 8(x9)
li x10, 0x62c5423e3e8b1f2d
sd x10, 16(x9)
li x10, 0xc5ea4da6bb4d20f8
sd x10, 24(x9)
li x10, 0x717446112188574d
sd x10, 32(x9)
li x10, 0x272d0d5e5dd09730
sd x10, 40(x9)
li x10, 0xbee9411f46311252
sd x10, 48(x9)
li x10, 0x4480dbdf82be4837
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
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 0(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.s f16, f18, f14
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x16, x19, -1454
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x18
c.andi x14, 23
li x2, 2415919055
c.sdsp x13, 8(sp)
fnmadd.s f15, f16, f19, f16, rup
csrrs x13, fflags, x0
remu x15, x16, x17
slti x15, x14, -969
remuw x18, x18, x14
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 11(x11)
li x9, 2415919070
c.ld x15, 8(x9)
fle.d x16, f19, f15
csrrs x18, fflags, x0
fnmadd.s f13, f20, f14, f15, rdn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.addi16sp sp, 16
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 5(x9)
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x17, x18
li x18, 2
csrrc x19, frm, x18
c.li x13, 5
fmsub.s f15, f17, f20, f13, rtz
csrrs x19, fflags, x0
li x8, 2415919068
lb x18, 13(x8)
remw x19, x20, x16
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.s f13, f13, f16, f20, rtz
csrrs x18, fflags, x0
div x20, x18, x14
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x14
addi x16, x20, 44
fence ir, iow
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x15, f15, f16
csrrs x14, fflags, x0
fminm.d f20, f16, f14
csrrs x15, fflags, x0
fadd.s f18, f17, f17, rup
csrrs x17, fflags, x0
fcvt.l.d x17, f16, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f13, f15, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srlw x15, x15, x14
fence.i
fcvt.d.l f18, x13, dyn
csrrs x20, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x14
csrrs x17, fflags, x0
li x10, 2415919071
c.sw x14, 12(x10)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
div x15, x18, x13
csrrsi x13, frm, 7
fmaxm.s f18, f13, f18
csrrs x16, fflags, x0
fle.s x15, f19, f16
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f15, f19, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
csrrci x14, dscratch0, 8
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 4(sp)
fmul.d f20, f13, f14, dyn
csrrs x14, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x14
fence.i
c.or x14, x14
c.ebreak
fminm.s f15, f18, f18
csrrs x19, fflags, x0
fcvt.w.s x17, f15, rup
csrrs x14, fflags, x0
fround.d f18, f16, rne
csrrs x19, fflags, x0
andi x13, x14, 1917
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x16, x14, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 10(x10)
rem x20, x13, x13
fli.d f13, 65536.0
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.add x16, x20
fence.i
froundnx.d f15, f13, dyn
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x16, fflags, x0
li x9, 2415919068
c.lw x13, 4(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1124611916
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x20, dcsr, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.d f17, f13, f18, dyn
csrrs x14, fflags, x0
divu x20, x17, x17
c.srli x14, 32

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