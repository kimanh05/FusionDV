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
li x13, 0x9cc44e559d10b3f
li x14, 0x6fbca40ce1c0250c
li x15, 0x971d279e5e464397
li x16, 0x9ae3c48599681de8
li x17, 0x34e80d6b84871b61
li x18, 0xd010e7f0d5364454
li x19, 0xd6224c48c514a987
li x20, 0xa23dcbd19a78acf2
li x8, 0xdc705a0384716c2f
fmv.d.x f13, x8
li x8, 0x21ceeb0ebf369072
fmv.d.x f14, x8
li x8, 0xbcd5e7fe299eb29b
fmv.d.x f15, x8
li x8, 0x995c23ee2f6722b2
fmv.d.x f16, x8
li x8, 0x10c8be1f611b41ae
fmv.d.x f17, x8
li x8, 0xc786e3f782a66a77
fmv.d.x f18, x8
li x8, 0x32a137eb60d4a951
fmv.d.x f19, x8
li x8, 0xff3835637fa233e4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1d31d3939d0dc0d7
sd x10, 0(x9)
li x10, 0x548000aabb9caa71
sd x10, 8(x9)
li x10, 0x5aa3934608ddc0f9
sd x10, 16(x9)
li x10, 0xf808c228741d97d0
sd x10, 24(x9)
li x10, 0x1360954b17e683d1
sd x10, 32(x9)
li x10, 0xf5720b0b5059b3cb
sd x10, 40(x9)
li x10, 0x221bfb30ea96abb6
sd x10, 48(x9)
li x10, 0x48427166201f153c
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
lui x15, 8192
c.li x16, -19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x10)
divw x18, x19, x14
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x14, x20
mulhsu x18, x19, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x19, x14
c.ebreak
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x19, 11
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.s f19, f15, f13, rne
csrrs x14, fflags, x0
fsqrt.s f17, f14, rtz
csrrs x13, fflags, x0
sltu x18, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.d f16, f16, f13, f19, dyn
csrrs x17, fflags, x0
li x10, 2415919058
c.sd x14, 0(x10)
fround.d f15, f13, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x13, 0x18
fence.i
fmax.d f15, f20, f17
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.d f20, f14, f19
csrrs x17, fflags, x0
mulhu x18, x16, x17
fcvt.d.lu f20, x16, rtz
csrrs x16, fflags, x0
fadd.s f16, f20, f18, dyn
csrrs x14, fflags, x0
c.li x14, 27
slti x17, x15, -1820
fence.i
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x17, x19, x17
c.mv x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f18, f19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.s f20, f14, f13
csrrs x14, fflags, x0
c.and x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x16, x14, x19
csrrwi x14, dpc, 5
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remuw x17, x16, x20
sll x18, x14, x18
fnmsub.s f15, f13, f20, f20, rne
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2649726639 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1382886245 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.wu f20, x20, rmm
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x13, x15
csrrci x15, dscratch0, 16
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.d f18, f15, f17
csrrs x18, fflags, x0
froundnx.d f15, f17, dyn
csrrs x14, fflags, x0
fence.i
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 6(x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
fcvt.l.s x14, f17, rdn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.d f16, f17, f14, f20, dyn
csrrs x16, fflags, x0
li x9, 2415919043
ld x17, 16(x9)
fence.i
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
fmadd.d f15, f13, f13, f20, rmm
csrrs x18, fflags, x0
fence.i
li x12, 2415919066
fsw f16, 3(x12)
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x13
csrrs x15, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 14(x10)
xori x14, x13, 747
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f18, f20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 4(x9)
divuw x17, x19, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 0(sp)
andi x13, x18, 855
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x17
csrrs x15, fflags, x0
fmv.w.x f16, x18
csrrs x18, fflags, x0
c.ebreak
fcvt.s.w f16, x14, dyn
csrrs x14, fflags, x0
fsgnj.s f20, f14, f18
csrrs x20, fflags, x0
fcvt.d.l f15, x13, rmm
csrrs x16, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
csrrci x18, dscratch1, 29
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3620330384148945133 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -6517644280665242721 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f14, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x17, x16
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
srliw x14, x19, 5
remw x20, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fclass.d x16, f13
csrrs x14, fflags, x0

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