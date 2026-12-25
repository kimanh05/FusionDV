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
li x13, 0x84537b1188a8e183
li x14, 0x228cf451aa34252
li x15, 0xa21bc54a51c79
li x16, 0xb2858796df7989fa
li x17, 0x5d2b160ccd946326
li x18, 0x7a5cda700de5eafa
li x19, 0xa3a76a3735a11a5e
li x20, 0xbb76bc7191037490
li x8, 0x114b6cba807d1f9c
fmv.d.x f13, x8
li x8, 0x60a6f013287f119
fmv.d.x f14, x8
li x8, 0x516c41c317d42f7d
fmv.d.x f15, x8
li x8, 0xf6f504d2056380a1
fmv.d.x f16, x8
li x8, 0xfadd5d993974cdab
fmv.d.x f17, x8
li x8, 0xd8c69e2592bb2cfe
fmv.d.x f18, x8
li x8, 0xee7abb045b9c692c
fmv.d.x f19, x8
li x8, 0x6af3ebfe399f2e07
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x15bd06a8c53183c5
sd x10, 0(x9)
li x10, 0xf06a5143974e78a0
sd x10, 8(x9)
li x10, 0x2fb8cc05979b238b
sd x10, 16(x9)
li x10, 0x2b9d0db7490e2e5a
sd x10, 24(x9)
li x10, 0x1f548b9d3087fe91
sd x10, 32(x9)
li x10, 0xfc7cc46837156534
sd x10, 40(x9)
li x10, 0x1dddc1a3a32afe06
sd x10, 48(x9)
li x10, 0x984fd5ce778c3a5f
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
fence.i
slli x15, x17, 63
li x11, 2415919066
lh x19, 11(x11)
fle.d x13, f15, f19
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x18, x20
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x19, x17, x14
mulhsu x16, x16, x18
mulhsu x18, x15, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x13
csrrs x15, fflags, x0
c.or x14, x13
li x9, 2415919058
lhu x15, 10(x9)
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 5(x8)
froundnx.d f13, f13, dyn
csrrs x19, fflags, x0
fence.i
addw x13, x14, x16
fmaxm.s f19, f19, f14
csrrs x17, fflags, x0
li x12, 2415919051
fsw f20, 9(x12)
csrrs x16, fflags, x0
sltiu x19, x19, -490
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fclass.s x14, f17
csrrs x18, fflags, x0
c.addiw x19, 3
li x20, 1 # SDModel boundary_value: integer boundary operand
slt x18, x20, x14
c.sub x14, x13
fminm.d f17, f15, f17
csrrs x13, fflags, x0
fnmadd.d f18, f16, f19, f19, dyn
csrrs x14, fflags, x0
fmv.x.w x19, f20
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.subw x13, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 12
fsqrt.s f14, f15, dyn
csrrs x17, fflags, x0
fence rw, rw
remw x16, x13, x15
fmv.w.x f19, x18
csrrs x15, fflags, x0
sll x20, x20, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, rtz
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 25
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 62
c.lui x14, 0xfffe7
fmax.s f18, f18, f20
csrrs x17, fflags, x0
csrrwi x20, time, 10
fmv.w.x f19, x15
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f15, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence w, r
li x14, -3820255650185194248
csrrs x15, dpc, x14
fdiv.s f19, f18, f14, rne
csrrs x14, fflags, x0
fence.i
fence.i
fcvt.w.d x18, f20, rup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slt x18, x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f14, f17, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
addiw x17, x20, -1915
fmul.d f18, f17, f19, dyn
csrrs x16, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x14, x18
remw x18, x20, x16
fmaxm.s f16, f15, f17
csrrs x13, fflags, x0
sraiw x19, x14, 19
fcvt.s.wu f13, x14, dyn
csrrs x14, fflags, x0
fminm.d f15, f16, f14
csrrs x16, fflags, x0
sub x14, x13, x18
c.xor x15, x13
fcvt.l.d x20, f16, rdn
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mul x14, x17, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.d x13, f19, rmm
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
mulw x14, x20, x14
mulhsu x20, x19, x20
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f19, f14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.lui x17, 0xe
li x2, 2415919050
c.lwsp x16, 16(sp)
fmsub.d f13, f19, f13, f14, rup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2473681985 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1731021449 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x17, x19, x16
addw x13, x20, x17
fmul.s f15, f14, f17, rne
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.l f15, x14, rne
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addw x20, x14, x18
csrrwi x15, dscratch1, 9
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x16, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup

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