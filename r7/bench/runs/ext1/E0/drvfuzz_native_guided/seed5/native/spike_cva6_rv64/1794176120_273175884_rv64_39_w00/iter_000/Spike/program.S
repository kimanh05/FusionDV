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
li x13, 0xef408c03c50fd471
li x14, 0xa7dc605f14a42f85
li x15, 0x92c679fe5ac68ea1
li x16, 0x8e7d9fa92f552770
li x17, 0x8cbc029fcff3db8e
li x18, 0x7e543018fef3a28e
li x19, 0xf3fcf60805950197
li x20, 0x9358f2a4da2f3627
li x8, 0xa64839133397eddc
fmv.d.x f13, x8
li x8, 0xd6d267b35b141b72
fmv.d.x f14, x8
li x8, 0xdc1cd33d828c74c0
fmv.d.x f15, x8
li x8, 0x97891db1bcc7935f
fmv.d.x f16, x8
li x8, 0xd306bf6bf4679e1a
fmv.d.x f17, x8
li x8, 0xaecbf4136c113147
fmv.d.x f18, x8
li x8, 0x1fe2075cb42df266
fmv.d.x f19, x8
li x8, 0x325703287f575708
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4abffcb779cd46a0
sd x10, 0(x9)
li x10, 0xe0bbffae5bfc8e8e
sd x10, 8(x9)
li x10, 0x752827e8c9aabc81
sd x10, 16(x9)
li x10, 0xd03f7aacd965cf6f
sd x10, 24(x9)
li x10, 0x269e76a6a1083a61
sd x10, 32(x9)
li x10, 0x3d92e4ceb04fe6cf
sd x10, 40(x9)
li x10, 0xcfc2e9424dd8d303
sd x10, 48(x9)
li x10, 0x599c2cb7af88d031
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remw x18, x20, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
csrrci x13, mtval2, 21
addi x20, x16, 1170
fminm.s f20, f15, f18
csrrs x19, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 6(x11)
csrrs x14, fflags, x0
fence.i
fmaxm.s f15, f18, f16
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x13, x16, x18
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x14, x18, x15
fence.i
rem x18, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919042
fsw f20, 8(x9)
csrrs x17, fflags, x0
li x8, 2415919036
ld x20, 4(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fence.i
fsgnj.s f20, f17, f20
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f17, f16, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f18, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.d x15, f20, f17
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, -6
fleq.s x20, f17, f15
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919037
lb x19, 14(x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, dyn
csrrs x17, fflags, x0
fence.i
slli x15, x17, 11
div x18, x14, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli x16, x15, 46
c.addiw x18, 13
fli.s f17, 0x1.0p-3
csrrs x14, fflags, x0
c.lui x14, 0xfffef
fence.i
c.srai x14, 19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x15
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
c.srai x15, 12
fence.i
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x17, x13
fleq.d x15, f20, f14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 61
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x20, x14
fcvt.l.d x15, f16, dyn
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x20, x14
c.and x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8452310930441272305 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
ori x18, x18, -1082
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f19, f14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.s f14, f15, f19
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, 842352036494846805
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrw x15, dscratch1, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
addiw x17, x20, 845
c.xor x13, x15
li x2, 2415919049
c.sdsp x20, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4531417697167809696 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 7009406982956532207 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f20, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.d f17, f15, f17, dyn
csrrs x20, fflags, x0
fcvt.s.d f18, f14, dyn
csrrs x19, fflags, x0
c.mv x19, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, rmm
csrrs x17, fflags, x0
li x12, 2415919046
c.sw x13, 16(x12)
fence.tso
fcvt.d.wu f15, x14
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 21
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 0(sp)
fminm.s f14, f16, f18
csrrs x19, fflags, x0
csrrci x17, mscratch, 24
li x12, 2415919035
c.sw x13, 16(x12)
fsub.d f20, f20, f19, dyn
csrrs x15, fflags, x0
fminm.d f13, f16, f15
csrrs x18, fflags, x0
fcvt.d.lu f18, x13, rdn
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sltiu x14, x14, -525
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup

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