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
li x13, 0x1576560943baa736
li x14, 0x3c1ab07168c003d
li x15, 0x5c0a7a56959647eb
li x16, 0xe5c7975c9b3e375a
li x17, 0xc81ef6b5fcc535da
li x18, 0x771e526aeea9433a
li x19, 0x1f2697a159bfb885
li x20, 0xe4efff4a74b17b24
li x8, 0x3dd3403c39a28c30
fmv.d.x f13, x8
li x8, 0x4b59f5c64b7970e4
fmv.d.x f14, x8
li x8, 0x3495de4522221129
fmv.d.x f15, x8
li x8, 0x2288d61533c490a9
fmv.d.x f16, x8
li x8, 0xd68c7cf0ab5b0988
fmv.d.x f17, x8
li x8, 0xc6fc9055de14aa42
fmv.d.x f18, x8
li x8, 0x63ca195edd727ef0
fmv.d.x f19, x8
li x8, 0x4444318bfb82aa0c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfbc261c73dd4d7e4
sd x10, 0(x9)
li x10, 0x37bb4914f900c6e7
sd x10, 8(x9)
li x10, 0xa05395d46c60b0a2
sd x10, 16(x9)
li x10, 0xa026cfe98991df5f
sd x10, 24(x9)
li x10, 0x80b9cbfb8c496d53
sd x10, 32(x9)
li x10, 0xb835eb2f9e5702bc
sd x10, 40(x9)
li x10, 0x563c454d069fc7a6
sd x10, 48(x9)
li x10, 0x33f1fc4a4718c82b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fcvt.s.wu f18, x18, rup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -7461588565745679044 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8725635560158835761 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addw x15, x17, x14
c.mv x17, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x17, fflags, x0
addiw x19, x20, -1953
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.s x17, f18, rmm
csrrs x13, fflags, x0
fence.i
c.lui x15, 0x1c
li x11, 2415919049
ld x17, 7(x11)
fcvt.wu.s x16, f14, rtz
csrrs x13, fflags, x0
li x13, 8388952853297671797
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x15, dscratch1, x13
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x10)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f16, f17, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
slli x19, x20, 45
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
fmul.d f20, f13, f19, rtz
csrrs x20, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x14, x16
c.addi16sp sp, 16
andi x19, x15, 1810
ori x15, x13, -1319
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srai x15, x17, 50
fli.s f15, 0x1.0p-7
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 30
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x15
remu x14, x18, x18
mulhsu x17, x16, x20
fence.tso
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x18, x17, x14
fence.i
fcvt.s.lu f17, x17, rtz
csrrs x17, fflags, x0
fsgnjx.d f18, f13, f19
csrrs x16, fflags, x0
mulhu x20, x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addiw x18, 20
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.lu.s x19, f20, rtz
csrrs x15, fflags, x0
mulhu x18, x16, x20
fleq.d x19, f17, f13
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9083153332199292064
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrs x15, dpc, x15
mulhsu x18, x14, x16
fence.i
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 1(x10)
c.andi x14, -22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x15, x13, x18
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f15, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.d f17, f17, f16
csrrs x17, fflags, x0
li x18, -6147535981812353336
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x15, dscratch1, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x18, rup
csrrs x19, fflags, x0
fmax.d f18, f20, f16
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x16
csrrs x19, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x8)
add x14, x14, x15
li x10, 2415919042
sw x18, 9(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x13
csrrs x20, fflags, x0
rem x14, x16, x20
fence.i
li x8, 2415919064
c.lw x14, 8(x8)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x13, x20
sltu x18, x15, x14
fclass.d x17, f17
csrrs x14, fflags, x0
fcvt.lu.s x20, f16, rtz
csrrs x13, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 9(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2456891075620647636 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4194309951996641255 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.s f19, f20, f16
csrrs x13, fflags, x0
mulh x18, x14, x14
fcvt.d.wu f20, x14
csrrs x20, fflags, x0
fence.i
c.nop
fli.s f18, 2.0
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x17, -22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup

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