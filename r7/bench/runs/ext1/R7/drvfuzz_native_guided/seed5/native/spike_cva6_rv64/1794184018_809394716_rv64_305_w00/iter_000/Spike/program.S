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
li x13, 0x6281f1ce895d6150
li x14, 0xb517fb9aa8f35e8
li x15, 0x43d77f7c99ce6ce9
li x16, 0x98ca452012519e12
li x17, 0xa7ed92fe6b25bca5
li x18, 0xaae4ac427bdb54fb
li x19, 0xd6750ba553875f54
li x20, 0xbf752a0d8e51fac4
li x8, 0xd20ffa355f5e4f5c
fmv.d.x f13, x8
li x8, 0x36dc6f7f03529f0e
fmv.d.x f14, x8
li x8, 0x4b5b68def267b051
fmv.d.x f15, x8
li x8, 0x893a05b949996826
fmv.d.x f16, x8
li x8, 0x9b7949616dbe35e9
fmv.d.x f17, x8
li x8, 0xd9435f473242647e
fmv.d.x f18, x8
li x8, 0xa23de83ab0339031
fmv.d.x f19, x8
li x8, 0xf1359ce475dff36c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3fe19f94ed13387a
sd x10, 0(x9)
li x10, 0x21d73f38eb86d59c
sd x10, 8(x9)
li x10, 0xf2cfd0a663c84000
sd x10, 16(x9)
li x10, 0xa418d88202caa0aa
sd x10, 24(x9)
li x10, 0x4dcf2279b328bf6f
sd x10, 32(x9)
li x10, 0x1e44093a6003266f
sd x10, 40(x9)
li x10, 0x173cb4465459194a
sd x10, 48(x9)
li x10, 0xea36aa362adea124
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
fcvt.wu.d x17, f19, rup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x18, x13, x15
fadd.s f18, f20, f13, dyn
csrrs x18, fflags, x0
remu x18, x17, x15
fclass.s x18, f19
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x20, dyn
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x13
csrrs x14, fflags, x0
fence.i
mulh x14, x20, x16
fround.s f16, f17, rne
csrrs x20, fflags, x0
fle.s x20, f13, f17
csrrs x17, fflags, x0
csrrwi x13, mcause, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
divuw x15, x20, x13
li x8, 2415919041
c.lw x13, 16(x8)
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x14, x18, -1765
fltq.s x19, f15, f15
csrrs x18, fflags, x0
fli.d f13, 0x1.0p-7
csrrs x16, fflags, x0
li x10, 2415919059
lb x16, 9(x10)
addw x15, x18, x20
c.lui x16, 0xffff9
div x20, x13, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x18, x14, x19
fclass.s x19, f17
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 33
fence.i
fltq.d x17, f13, f13
csrrs x20, fflags, x0
or x16, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.d f13, f14, f18, rup
csrrs x19, fflags, x0
feq.d x20, f15, f14
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
ori x15, x17, 1200
fence.i
li x9, 2415919072
fsw f19, 9(x9)
csrrs x15, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x13, x20, x20
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x19
remu x17, x20, x15
fcvt.l.s x19, f19, dyn
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x14, x18, 177
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f15, f17, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f14, f13, f19
csrrs x18, fflags, x0
c.add x18, x17
fmax.s f17, f14, f14
csrrs x17, fflags, x0
c.lui x19, 0xffff0
li x20, -2728118912704514434
csrrc x17, mtval2, x20
fcvt.d.s f17, f18
csrrs x20, fflags, x0
li x10, 2415919035
lwu x16, 5(x10)
c.xor x13, x13
li x15, 7003858828022538050
csrrc x13, time, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x17, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f15, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.d x16, f19
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slt x20, x16, x16
c.and x13, x13
lui x13, 245760
remu x19, x16, x15
fdiv.d f13, f13, f16, rmm
csrrs x19, fflags, x0
slliw x16, x18, 15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -3561605783765990482
csrrc x15, mtval2, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x9)
li x12, 2415919039
c.ld x15, 8(x12)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f13, f16, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.add x19, x14
fround.s f15, f19, rmm
csrrs x17, fflags, x0
li x2, 2415919038
c.swsp x16, 16(sp)
fence.i
fmin.s f19, f18, f14
csrrs x13, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 12(x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x18, x17, 1270
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x17, x16
li x11, 2415919051
c.sd x14, 0(x11)
mulhsu x15, x16, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x14, x15
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x14, x18
fcvt.wu.d x14, f15, dyn
csrrs x14, fflags, x0
sraw x15, x18, x14
c.nop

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