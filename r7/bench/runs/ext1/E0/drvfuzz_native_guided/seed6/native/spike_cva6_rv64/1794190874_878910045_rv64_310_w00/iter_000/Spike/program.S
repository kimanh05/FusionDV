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
li x13, 0xb6cea48678446dd3
li x14, 0x1425414c94e0c891
li x15, 0x121e15f2d6dbc294
li x16, 0xf6e5f1c0ac20bf4b
li x17, 0x7466a10e10d1833f
li x18, 0x17a728a43eae19fc
li x19, 0x66d63ded3772fcaa
li x20, 0xf2ff143c35e6f13f
li x8, 0x9f21fc7952ee0aba
fmv.d.x f13, x8
li x8, 0x2de453995eec055c
fmv.d.x f14, x8
li x8, 0xdc7fe66e6802030a
fmv.d.x f15, x8
li x8, 0xb4040bebd72c778f
fmv.d.x f16, x8
li x8, 0xba282d2c265acb6e
fmv.d.x f17, x8
li x8, 0xf04fde82f0e027da
fmv.d.x f18, x8
li x8, 0x2e090032f666fd8b
fmv.d.x f19, x8
li x8, 0x4d86f4474d2ca458
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeeedf3f1e28a75d4
sd x10, 0(x9)
li x10, 0x76d7435f6b2bb7f9
sd x10, 8(x9)
li x10, 0xb5ad3ab10b58a5c9
sd x10, 16(x9)
li x10, 0xa94a09fcc42b8a1
sd x10, 24(x9)
li x10, 0x2695a792fb6e7edf
sd x10, 32(x9)
li x10, 0xc44aa5063614d226
sd x10, 40(x9)
li x10, 0x992183669762acf5
sd x10, 48(x9)
li x10, 0xf8a9f11ac5c6f6a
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
fsgnj.s f14, f14, f17
csrrs x18, fflags, x0
fltq.d x13, f15, f15
csrrs x15, fflags, x0
fence.tso
fli.d f13, 8.0
csrrs x14, fflags, x0
li x10, 2415919068
lw x17, 15(x10)
flt.s x20, f20, f20
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sub x19, x19, x16
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x16
fleq.d x20, f17, f18
csrrs x20, fflags, x0
li x9, 2415919058
c.sw x15, 4(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x15, dscratch0, 25
divw x17, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919048
sd x18, 11(x11)
fle.d x14, f16, f18
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.s x20, f15
csrrs x19, fflags, x0
fminm.s f13, f20, f16
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919071
lh x18, 2(x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x16, x13, x18
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.sub x13, x15
mulw x13, x17, x16
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x18, x15
lui x13, 860160
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.d f16, f18, f18, f18, rmm
csrrs x15, fflags, x0
fround.s f19, f20, rdn
csrrs x17, fflags, x0
mulhsu x13, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f19, f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
srli x17, x17, 0
fltq.s x13, f16, f15
csrrs x15, fflags, x0
fmaxm.d f18, f18, f15
csrrs x18, fflags, x0
fsgnjx.d f14, f17, f16
csrrs x20, fflags, x0
fmv.d.x f13, x13
csrrs x15, fflags, x0
fence.i
sub x17, x16, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
xori x18, x15, -1287
c.sub x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 537228817 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2176989313 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.mv x18, x16
li x15, -1517478759378520271
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x13, mtval, x15
c.addi x16, 17
fence.i
mulhsu x17, x15, x20
fence.i
div x13, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x19
fcvt.w.s x13, f14, rup
csrrs x16, fflags, x0
fcvt.d.lu f18, x16, rne
csrrs x16, fflags, x0
c.addiw x16, -1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x17
fence.i
li x2, 2415919064
c.swsp x20, 0(sp)
fcvt.wu.d x15, f15, dyn
csrrs x17, fflags, x0
srliw x14, x14, 30
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fadd.s f18, f14, f19, rmm
csrrs x13, fflags, x0
fcvt.s.wu f17, x20, dyn
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fnmsub.s f14, f19, f14, f14, rne
csrrs x16, fflags, x0
li x11, 2415919071
lwu x19, 15(x11)
li x10, 2415919039
sb x20, 2(x10)
c.andi x15, 25
fcvt.w.d x14, f17, rup
csrrs x18, fflags, x0
li x13, -6752034341034032765
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrc x20, instret, x13
c.addiw x15, 24
fround.s f16, f13, rmm
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 1(x12)
csrrs x15, fflags, x0
sraw x15, x19, x15
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x20, x16
fmin.d f16, f19, f19
csrrs x14, fflags, x0
fence.i
c.srli x14, 10
fence.i
fmaxm.d f20, f16, f15
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x20, x18, x16
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 4(x10)
c.li x14, 23
remw x13, x20, x18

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