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
li x13, 0xded2b35180efeca8
li x14, 0xe00b1ee45b39d3d
li x15, 0xd1a5ebb2f60a4702
li x16, 0x92fd9498ae329e7b
li x17, 0x495d865be9c9c61b
li x18, 0x745910bb65b96d45
li x19, 0x8fe98c625c768f4b
li x20, 0x38c611c78e941b57
li x8, 0x27a2582a254a0beb
fmv.d.x f13, x8
li x8, 0xda73b66929a6169b
fmv.d.x f14, x8
li x8, 0xbee41b3d64536215
fmv.d.x f15, x8
li x8, 0x167193847d0bddbc
fmv.d.x f16, x8
li x8, 0x62c87e0677d772a8
fmv.d.x f17, x8
li x8, 0xb7b451c0bc561ab
fmv.d.x f18, x8
li x8, 0xb5c01b7a1da71bc5
fmv.d.x f19, x8
li x8, 0x2ba95e075e67dc8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc4ed0f746994caa6
sd x10, 0(x9)
li x10, 0x99b46e463b4b45ec
sd x10, 8(x9)
li x10, 0x1879890aa34a1661
sd x10, 16(x9)
li x10, 0x250e081f79ce3186
sd x10, 24(x9)
li x10, 0xf0aff121da3c7625
sd x10, 32(x9)
li x10, 0x55104fef32005c94
sd x10, 40(x9)
li x10, 0xc3240fca033e6a80
sd x10, 48(x9)
li x10, 0xcbcefe7f2d7bbc82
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
sraiw x15, x13, 15
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x13, fflags, x0
fli.s f16, -1.0
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f16, f17, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.d f20, f13, f18, rtz
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x20, x20, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x18, 235
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x9)
fcvt.s.d f16, f19, dyn
csrrs x15, fflags, x0
li x12, 2415919047
lh x16, 15(x12)
fmv.w.x f13, x18
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f16, f13, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x18, f16, f19
csrrs x14, fflags, x0
fence.i
li x11, 2415919047
lwu x19, 11(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence r, o
fsgnjx.s f14, f16, f18
csrrs x17, fflags, x0
subw x14, x17, x19
fsqrt.d f18, f19, rup
csrrs x16, fflags, x0
li x10, 2415919057
fsd f18, 14(x10)
csrrs x16, fflags, x0
fcvt.s.w f16, x15, rup
csrrs x13, fflags, x0
divu x19, x18, x19
div x17, x16, x19
c.lui x20, 0x2
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
andi x20, x19, -163
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, 21
fcvt.s.w f17, x19, rdn
csrrs x14, fflags, x0
fmaxm.s f17, f18, f18
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x16, x17, x17
fcvt.s.l f14, x19, dyn
csrrs x15, fflags, x0
fence.i
remw x18, x14, x17
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x14, x13, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x14, x13, x15
fcvt.s.wu f13, x16, dyn
csrrs x20, fflags, x0
fli.d f20, 128.0
csrrs x16, fflags, x0
fmsub.s f20, f20, f20, f18, rdn
csrrs x18, fflags, x0
fence.i
c.li x17, 0
addi x18, x19, 962
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.lu f13, x16, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.d f15, f13, f16, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.sub x15, x15
fclass.d x13, f19
csrrs x17, fflags, x0
fence iorw, iorw
c.subw x15, x13
c.and x15, x14
li x9, 2415919033
sb x14, 0(x9)
c.add x14, x15
fence.i
fence.i
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x19
c.srli x14, 4
fsgnjx.d f18, f17, f17
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 49
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x11)
fmv.x.d x18, f18
csrrs x14, fflags, x0
li x12, 2415919038
fld f18, 8(x12)
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x18, -4
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 1(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fminm.s f13, f16, f13
csrrs x17, fflags, x0
li x2, 2415919047
c.ldsp x19, 0(sp)
li x9, 2415919045
lhu x19, 13(x9)
csrrci x18, mscratch, 27
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x15
c.srli x15, 57
fnmsub.d f16, f14, f17, f15, dyn
csrrs x16, fflags, x0
fmadd.d f16, f15, f14, f18, rdn
csrrs x18, fflags, x0
fence.i
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f16, f19, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 13(x11)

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