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
li x13, 0x67e788b28980221d
li x14, 0x2ea08b6c7652428d
li x15, 0xaf3e584be9fc4d3
li x16, 0xd0eeeb8c8ce8ff50
li x17, 0x6de251ba283bc084
li x18, 0x6210a670c813c092
li x19, 0xdaeba9b016c6a92
li x20, 0xbc4f0b6d03662171
li x8, 0xa9613062be4d1f7
fmv.d.x f13, x8
li x8, 0xe3c7a38fb11cc567
fmv.d.x f14, x8
li x8, 0x2fdbd418762a65c9
fmv.d.x f15, x8
li x8, 0xe112af609384dbbe
fmv.d.x f16, x8
li x8, 0x34b3f5a3ef71f6b2
fmv.d.x f17, x8
li x8, 0x6f488afcc1605d52
fmv.d.x f18, x8
li x8, 0x34ec9b50db3afdd3
fmv.d.x f19, x8
li x8, 0xd70570f24df3a62e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x35e1bf2343bc3c5f
sd x10, 0(x9)
li x10, 0x54dc8f578263c028
sd x10, 8(x9)
li x10, 0xcf6f468cfde3149
sd x10, 16(x9)
li x10, 0xf7939d79748ada4b
sd x10, 24(x9)
li x10, 0xd8624d9eda890b4b
sd x10, 32(x9)
li x10, 0xd1806aab638a272c
sd x10, 40(x9)
li x10, 0x31152886ab10f001
sd x10, 48(x9)
li x10, 0x84935b2d2b46b035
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
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 12(x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x17, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f19, f14, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
c.addiw x17, 23
rem x17, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x13
c.li x13, -17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
mul x20, x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032
lhu x20, 5(x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x13, x19, 1024
li x2, 2415919058
c.sdsp x16, 16(sp)
c.lui x13, 0x5
fence.i
fcvt.l.s x18, f16, rtz
csrrs x15, fflags, x0
fltq.s x15, f14, f16
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 47
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x15, dyn
csrrs x20, fflags, x0
srai x15, x18, 2
fcvt.d.wu f19, x16
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f19, f13, f18, rdn
csrrs x19, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 13(x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
addw x18, x16, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x18
csrrs x19, fflags, x0
fence.i
c.srli x14, 5
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.andi x15, -4
li x2, 2415919059
c.swsp x13, 4(sp)
froundnx.d f13, f19, rdn
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x13
fle.s x14, f19, f19
csrrs x18, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sraw x19, x19, x19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x17, x19
fsgnj.d f14, f13, f14
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x13
csrrs x17, fflags, x0
fmaxm.d f13, f16, f15
csrrs x18, fflags, x0
li x2, 2415919063
c.swsp x14, 8(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x16, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x17, -28
fence.i
fcvt.s.w f15, x14, rdn
csrrs x17, fflags, x0
fence.i
fsqrt.d f13, f19, dyn
csrrs x19, fflags, x0
fmv.d.x f17, x15
csrrs x19, fflags, x0
sraiw x19, x20, 30
li x12, 2415919057
fsd f13, 15(x12)
csrrs x16, fflags, x0
li x10, 2415919034
c.sd x15, 0(x10)
csrrwi x14, dscratch1, 23
fdiv.d f18, f19, f19, dyn
csrrs x15, fflags, x0
c.sub x14, x13
froundnx.s f14, f16, rne
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x17, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 5(x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
addiw x16, x16, -230
fli.d f15, min
csrrs x16, fflags, x0
flt.d x15, f18, f18
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x19, x15
mul x18, x17, x19
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x14, x13
fence.i
fadd.d f15, f15, f14, rup
csrrs x14, fflags, x0
fminm.d f19, f20, f16
csrrs x18, fflags, x0
lui x17, 151552
li x2, 2415919058
c.ldsp x20, 8(sp)
mulw x15, x18, x19
li x12, 2415919053
fld f20, 4(x12)
csrrs x13, fflags, x0
li x20, -6829353764354375695
csrrs x14, cycle, x20
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f13, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 0(x8)
fle.s x13, f13, f19
csrrs x15, fflags, x0
fround.s f20, f14, rup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x13, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
subw x20, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence w, iow
fsub.s f14, f14, f18, rmm
csrrs x18, fflags, x0
xori x19, x18, 1184
fence.i
li x8, 2415919053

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