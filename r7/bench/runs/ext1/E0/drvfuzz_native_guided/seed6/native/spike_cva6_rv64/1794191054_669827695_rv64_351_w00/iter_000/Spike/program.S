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
li x13, 0xc2a3509bc1ce343e
li x14, 0xfc382009ed4169ae
li x15, 0xc8cf0decf51050b6
li x16, 0xda82901def42e2c
li x17, 0xc19146bd061b76ee
li x18, 0x34d9d03999b6b424
li x19, 0xc5c5f4ce6309bf76
li x20, 0x6582cd6f74d52d5f
li x8, 0xbf896bcc28d8bcbb
fmv.d.x f13, x8
li x8, 0x17a5a9493c764646
fmv.d.x f14, x8
li x8, 0xf07492f51dd72769
fmv.d.x f15, x8
li x8, 0x35d870d5ecfcb6a0
fmv.d.x f16, x8
li x8, 0x9011ae030c72a2cb
fmv.d.x f17, x8
li x8, 0x6d0793ce05d8346
fmv.d.x f18, x8
li x8, 0x4789986fbbfb4858
fmv.d.x f19, x8
li x8, 0xda1d361e0a428fb9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8defbaaeaf347a6c
sd x10, 0(x9)
li x10, 0xe20d48b9095645a6
sd x10, 8(x9)
li x10, 0x43ed8dac607d5d67
sd x10, 16(x9)
li x10, 0x21d07d4ab7dab1ad
sd x10, 24(x9)
li x10, 0xaed53c6afef585bf
sd x10, 32(x9)
li x10, 0x18457512257beacd
sd x10, 40(x9)
li x10, 0xbf3096b2785372f8
sd x10, 48(x9)
li x10, 0x64e2a95c34daa789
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
csrrci x17, mtval, 1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.wu.s x16, f17, dyn
csrrs x18, fflags, x0
fmadd.s f20, f13, f19, f15, rtz
csrrs x15, fflags, x0
fdiv.d f14, f14, f14, rup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f13, f13, f20
csrrs x20, fflags, x0
fmin.d f14, f20, f13
csrrs x15, fflags, x0
fleq.d x19, f14, f15
csrrs x18, fflags, x0
li x8, 2415919050
lh x16, 13(x8)
remuw x15, x16, x17
fminm.s f18, f19, f14
csrrs x19, fflags, x0
fcvt.s.w f18, x14, rtz
csrrs x18, fflags, x0
mul x17, x17, x18
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x20, x13
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x19, x13
li x2, 2415919040
c.lwsp x16, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f18, f20, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fsgnjn.s f18, f17, f20
csrrs x18, fflags, x0
fmin.d f20, f14, f20
csrrs x17, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 14(x11)
sraw x13, x14, x16
fcvt.wu.d x14, f14, dyn
csrrs x16, fflags, x0
fli.d f16, 0.625
csrrs x15, fflags, x0
fmul.d f14, f15, f14, dyn
csrrs x19, fflags, x0
fadd.s f18, f16, f19, rdn
csrrs x18, fflags, x0
c.addi16sp sp, 16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fsqrt.s f16, f16, dyn
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x13, x20, 1089
c.lui x20, 0x11
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 1(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f13, f15, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.d x18, f14, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 4(x9)
li x18, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x14, x19
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x14, x16
fli.d f14, 0.25
csrrs x18, fflags, x0
c.addw x13, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x15, x17, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x13, x13, x14
li x14, -377027605390502486
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrw x13, cycle, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x20, x17
mulhu x13, x16, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 6
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x13, x20, 2
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 0(x11)
csrrs x17, fflags, x0
fsgnjx.d f20, f17, f17
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fclass.d x15, f13
csrrs x13, fflags, x0
li x10, 2415919058
c.sd x15, 8(x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x20, x19, x16
fence.tso
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.s f16, f19, f13, rdn
csrrs x18, fflags, x0
c.ebreak
fnmsub.s f18, f17, f18, f20, rup
csrrs x19, fflags, x0
sub x13, x16, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x18, x14, 42
mulhsu x17, x14, x14
li x9, 2415919071
flw f18, 16(x9)
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x14, dyn
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x13, 46
li x9, 2415919059
lh x19, 7(x9)
c.li x15, 28
li x8, 2415919052
c.sd x13, 16(x8)
fround.s f17, f13, dyn
csrrs x14, fflags, x0
li x9, 2415919062
c.lw x15, 16(x9)
c.add x17, x20
fence.i
fence.i
fltq.d x15, f13, f19
csrrs x13, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x18
sraw x19, x18, x19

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