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
li x13, 0xd4c57e3342b68fa1
li x14, 0x25b03f2571ce9f2b
li x15, 0x2698dc3110a59760
li x16, 0x837a8a03586856a7
li x17, 0xb498898b94b80dc2
li x18, 0x1768de38ccac5b65
li x19, 0x7abc9e7e3659098
li x20, 0xafa59b3d76147fcd
li x8, 0x1d94c9c9cabb4629
fmv.d.x f13, x8
li x8, 0xf1c3dfeafafbaeea
fmv.d.x f14, x8
li x8, 0xd59231cbf3a540c9
fmv.d.x f15, x8
li x8, 0x242592aa5b4df0d7
fmv.d.x f16, x8
li x8, 0x840ed9a8e2cb524f
fmv.d.x f17, x8
li x8, 0x27917b39cfcc2e2f
fmv.d.x f18, x8
li x8, 0xae7c7b0aa9a4cdf6
fmv.d.x f19, x8
li x8, 0x11384636dea9ce8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe70c706de28e69c6
sd x10, 0(x9)
li x10, 0xdd8f80b4208c56a6
sd x10, 8(x9)
li x10, 0x5748f5fdb5ad6c63
sd x10, 16(x9)
li x10, 0x6502b86cbe8b404a
sd x10, 24(x9)
li x10, 0x371e8d7654ad7119
sd x10, 32(x9)
li x10, 0x68476c50fae8b845
sd x10, 40(x9)
li x10, 0x2722f4c6605b082c
sd x10, 48(x9)
li x10, 0xfd6d3ec7920ac7c4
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
li x15, -7238896240777544452
csrrc x18, mtval2, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x14, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x19, x15
fcvt.d.s f19, f16
csrrs x15, fflags, x0
fcvt.d.w f14, x17
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x20, x18, -1956
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f13, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f19, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 12
froundnx.s f20, f14, rne
csrrs x15, fflags, x0
fence.i
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 5(x8)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x19
fdiv.s f16, f17, f13, rdn
csrrs x19, fflags, x0
li x8, 2415919055
fld f17, 14(x8)
csrrs x20, fflags, x0
fdiv.d f14, f20, f18, rmm
csrrs x20, fflags, x0
lui x17, 720896
li x10, 2415919067
fsd f16, 2(x10)
csrrs x20, fflags, x0
fence ow, iorw
fsub.s f18, f15, f15, dyn
csrrs x17, fflags, x0
fmsub.d f18, f17, f17, f18, rup
csrrs x15, fflags, x0
c.srai x13, 27
fmul.d f19, f15, f15, dyn
csrrs x14, fflags, x0
c.lui x14, 0xffffd
fmin.s f17, f17, f19
csrrs x19, fflags, x0
mulhsu x13, x14, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x15
fmax.s f14, f18, f18
csrrs x18, fflags, x0
fmaxm.s f15, f14, f14
csrrs x20, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f13, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x15, 17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x15, x13
fence.i
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x13, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x2, 2415919047
c.sdsp x20, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x10, 2415919050
lbu x16, 4(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x14, 53
mulhsu x20, x14, x18
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x20, x19, x18
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
sllw x14, x15, x14
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x17
c.or x14, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x19, x16
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x18, x13
c.addw x13, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x16, x17, 3
c.addi x13, 26
fsgnjn.d f16, f18, f15
csrrs x18, fflags, x0
rem x17, x17, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
fcvt.w.s x18, f16, dyn
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x20
c.mv x13, x16
c.lui x16, 0xfffe2
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, rmm
csrrs x19, fflags, x0
fle.d x16, f19, f15
csrrs x16, fflags, x0
c.li x15, -21
li x2, 2415919048
c.sdsp x20, 16(sp)
li x2, 2415919063
c.swsp x14, 12(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 6758390669186269034
csrrw x14, cycle, x18
fence.i
fmaxm.s f13, f15, f14
csrrs x17, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 14(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
xor x15, x20, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
sltiu x15, x19, -379
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f19, f17, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srai x19, x20, 19
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 15(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3284668338 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2244919886 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f14, f15, f18
csrrs x20, fflags, x0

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