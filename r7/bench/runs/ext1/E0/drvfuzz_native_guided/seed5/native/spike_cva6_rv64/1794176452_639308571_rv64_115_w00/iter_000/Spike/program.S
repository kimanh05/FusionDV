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
li x13, 0xb29a0e5a72f4af81
li x14, 0x6aab1606d45b3f02
li x15, 0xdcebba8ca76a475c
li x16, 0xf9915e318e9c3db7
li x17, 0xfd3b44a1a8d40997
li x18, 0xce291b6ead6dd6de
li x19, 0x988e54b876f5de5a
li x20, 0x533493740231dc51
li x8, 0xf9e4e50cebb8a260
fmv.d.x f13, x8
li x8, 0xe15a0037f5bd6cba
fmv.d.x f14, x8
li x8, 0x9bc8281c200334fa
fmv.d.x f15, x8
li x8, 0xd16ad4906f73219e
fmv.d.x f16, x8
li x8, 0xe309d6c5d01a1a94
fmv.d.x f17, x8
li x8, 0xc6a09e54acd91c46
fmv.d.x f18, x8
li x8, 0x9f02422fb0dd534f
fmv.d.x f19, x8
li x8, 0x6265198b98aa70d1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1e129fad504af18c
sd x10, 0(x9)
li x10, 0xfea0de26f2710b57
sd x10, 8(x9)
li x10, 0xd8687b80308ba0d0
sd x10, 16(x9)
li x10, 0x5bc905b63ddd7ae
sd x10, 24(x9)
li x10, 0x26673afae6a316c7
sd x10, 32(x9)
li x10, 0xa0df97ac182884a4
sd x10, 40(x9)
li x10, 0xc46cb064d41a0212
sd x10, 48(x9)
li x10, 0x818245e39b954213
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
fmin.s f19, f15, f13
csrrs x13, fflags, x0
li x9, 2415919053
c.ld x15, 0(x9)
xori x19, x15, -1618
fltq.d x16, f20, f13
csrrs x20, fflags, x0
csrrci x15, dcsr, 10
fcvt.wu.s x20, f14, dyn
csrrs x17, fflags, x0
fsgnj.d f18, f15, f17
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fadd.d f20, f14, f14, rne
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x14, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.d f14, f15, f17, f17, rup
csrrs x15, fflags, x0
c.add x18, x14
fleq.d x16, f16, f19
csrrs x13, fflags, x0
mulhu x16, x20, x14
fsub.s f20, f20, f14, rne
csrrs x13, fflags, x0
mulhu x18, x16, x14
li x16, 1091157452
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x15, dcsr, x16
remu x18, x13, x19
fsgnjx.d f19, f18, f14
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, -29
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x16, x18
remuw x20, x18, x18
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f14, f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 7(x11)
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x17, rne
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x13, x20
fence.i
lui x17, 385024
srl x19, x20, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 29
fence.i
c.add x16, x14
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.mv x18, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
froundnx.d f16, f20, rtz
csrrs x17, fflags, x0
divw x15, x14, x17
sraiw x16, x13, 6
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x19
csrrs x18, fflags, x0
fleq.d x13, f17, f13
csrrs x16, fflags, x0
c.lui x18, 0x1c
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x14, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f13, f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919044
lwu x20, 10(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3588630805 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2022698405 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.s f15, f20, f13
csrrs x16, fflags, x0
fcvt.d.s f16, f14
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x14, x13, x19
fmv.x.d x16, f18
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
fence.i
csrrwi x13, mtval2, 4
fcvt.wu.s x20, f20, dyn
csrrs x18, fflags, x0
fli.d f13, 65536.0
csrrs x15, fflags, x0
fsqrt.d f19, f15, dyn
csrrs x19, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sll x14, x17, x18
fleq.s x14, f14, f16
csrrs x17, fflags, x0
divuw x17, x20, x17
fsub.s f16, f14, f17, dyn
csrrs x15, fflags, x0
li x11, 2415919034
c.lw x13, 8(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f20, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x17, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -3341410015341306119
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x14, dscratch0, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.s f18, f20, f13
csrrs x15, fflags, x0
lui x15, 143360
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srai x20, x18, 4
li x15, 1 # SDModel boundary_value: integer boundary operand
c.slli x15, 13
fcvt.d.s f13, f16
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x14, x15, x17
fence.i
li x12, 2415919033
lh x15, 8(x12)
fcvt.s.d f17, f14, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0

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