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
li x13, 0x50136c2dc13e0ee0
li x14, 0x29e238a58dcbc6be
li x15, 0xcd3506d812d45005
li x16, 0x660bb321f4bc7a87
li x17, 0x4a5a4dba2e2d1de3
li x18, 0xc9700dbe6a7014f2
li x19, 0xcdd55399cb9fd0f7
li x20, 0x6ee8b72ac3cb95b
li x8, 0x7d5f339e67529552
fmv.d.x f13, x8
li x8, 0x5e1104baee5dde42
fmv.d.x f14, x8
li x8, 0x4553789271c98e51
fmv.d.x f15, x8
li x8, 0xf6b0ff14394ccc50
fmv.d.x f16, x8
li x8, 0x569e1280c7228a34
fmv.d.x f17, x8
li x8, 0x43be8669581beefd
fmv.d.x f18, x8
li x8, 0x6c89eac0b4a326ec
fmv.d.x f19, x8
li x8, 0x716e8845b89de47f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa9fa6e53e54a5608
sd x10, 0(x9)
li x10, 0x8b1ce505fbe8dd3c
sd x10, 8(x9)
li x10, 0x193ff3ecd1e3104a
sd x10, 16(x9)
li x10, 0x7be19aeb04d3fcfc
sd x10, 24(x9)
li x10, 0x2acab3f8e7013c13
sd x10, 32(x9)
li x10, 0x8c630f987f9e683c
sd x10, 40(x9)
li x10, 0xb24d8cca63a76fc7
sd x10, 48(x9)
li x10, 0xf0f98776e74d2fa6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
fence rw, w
xori x14, x14, -1606
fmax.s f20, f16, f13
csrrs x13, fflags, x0
fclass.d x19, f13
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fnmadd.d f19, f13, f13, f14, rup
csrrs x13, fflags, x0
fmaxm.s f15, f18, f20
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 56
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8725536349720449222 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 5555088447873168340 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.xor x14, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, dyn
csrrs x14, fflags, x0
fence.i
divuw x19, x20, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srli x14, x15, 46
fle.s x18, f17, f13
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sltiu x19, x17, 1084
divu x16, x20, x20
c.mv x18, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x20, x17
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919050
c.ldsp x13, 16(sp)
sllw x18, x13, x13
remw x20, x20, x14
fnmsub.s f18, f17, f15, f15, rtz
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 9(x11)
c.addiw x15, 26
li x15, -1 # SDModel boundary_value: integer boundary operand
slt x20, x15, x18
subw x17, x20, x14
lui x16, 40960
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 10(x11)
csrrs x17, fflags, x0
flt.s x18, f20, f14
csrrs x19, fflags, x0
mulhu x19, x19, x15
rem x13, x18, x16
c.li x15, -20
divw x20, x20, x14
fcvt.d.w f17, x18
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnj.d f17, f17, f20
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x2, 2415919066
c.swsp x15, 4(sp)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x11)
c.ebreak
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
c.li x18, 17
c.andi x15, 5
remuw x16, x18, x15
fence.i
flt.d x16, f15, f15
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 33
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x17, rtz
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x20, rdn
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.s f14, f18, f15
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
csrrci x13, mtval2, 18
fli.d f20, 1.5
csrrs x15, fflags, x0
xori x20, x15, 1839
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x18, x20
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 15(x11)
csrrs x19, fflags, x0
fadd.s f15, f15, f17, dyn
csrrs x19, fflags, x0
fsgnj.s f15, f15, f15
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 29
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x16, x17, x20
fmv.x.d x17, f20
csrrs x16, fflags, x0
fence.i
remu x15, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltu x19, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
slt x17, x18, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x13
fmv.x.d x16, f18
csrrs x18, fflags, x0
c.li x18, -32
c.andi x13, -7
fcvt.s.lu f13, x20, dyn
csrrs x20, fflags, x0
fmul.s f17, f20, f20, dyn
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x16, x18, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup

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