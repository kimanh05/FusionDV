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
li x13, 0xb9064e85adfda766
li x14, 0x6d6e32bbad1754ea
li x15, 0x46c7ff1a183c3ec
li x16, 0xc8873076aa9d78c3
li x17, 0xad6e2a6d1e1bc397
li x18, 0xb527045497d167a1
li x19, 0x2269f925e2b27846
li x20, 0xa46e4101371ddfe4
li x8, 0x635ed1b8d6dcbb5
fmv.d.x f13, x8
li x8, 0x8c29cf8f88a1e83b
fmv.d.x f14, x8
li x8, 0xac4a631a0f6a7737
fmv.d.x f15, x8
li x8, 0x98d2e61a91ad4c62
fmv.d.x f16, x8
li x8, 0x3edc781c977217aa
fmv.d.x f17, x8
li x8, 0x6bcfe880f2caf8d4
fmv.d.x f18, x8
li x8, 0x2e65bd8d2a48c9c8
fmv.d.x f19, x8
li x8, 0xe5a7c321629c97cb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x90fe63b3c1075d1d
sd x10, 0(x9)
li x10, 0xacb7c2a6a7df195a
sd x10, 8(x9)
li x10, 0x6521b33d3547be5c
sd x10, 16(x9)
li x10, 0xf5f1780f74837561
sd x10, 24(x9)
li x10, 0x31519e69c7b3edd9
sd x10, 32(x9)
li x10, 0xbc5f054e86acedcc
sd x10, 40(x9)
li x10, 0xb1e27a13709c006a
sd x10, 48(x9)
li x10, 0xa6a8eb0eddef2a6a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x14, -29
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x18, x20, 10
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x14, x14
fence.i
fence.i
fence.i
fltq.s x17, f14, f17
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, 6
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x19
fmadd.d f19, f19, f13, f13, dyn
csrrs x20, fflags, x0
fnmadd.s f18, f20, f17, f14, dyn
csrrs x18, fflags, x0
xori x14, x13, -874
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x17, x19
fltq.d x17, f15, f16
csrrs x18, fflags, x0
fence.i
fcvt.lu.s x16, f19, rtz
csrrs x16, fflags, x0
remu x15, x14, x19
fcvt.s.w f13, x13, rmm
csrrs x19, fflags, x0
c.lui x17, 0x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, 12
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.d f20, f17, f16, rne
csrrs x13, fflags, x0
fcvt.s.w f16, x19, rup
csrrs x19, fflags, x0
fence.i
fcvt.s.lu f15, x19, dyn
csrrs x16, fflags, x0
fmv.w.x f15, x15
csrrs x18, fflags, x0
fmul.s f20, f15, f16, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919061
c.sw x14, 8(x9)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f17, f15, f19
csrrs x16, fflags, x0
csrrci x18, fcsr, 6
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -5113528848394097719 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9050119874713015863 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
srl x17, x19, x17
fcvt.wu.s x14, f17, rdn
csrrs x17, fflags, x0
fltq.s x20, f19, f18
csrrs x20, fflags, x0
fcvt.s.d f16, f18, rup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919043
lh x14, 5(x10)
fmv.d.x f20, x14
csrrs x17, fflags, x0
c.srli x14, 15
sll x14, x15, x19
csrrsi x18, cycle, 23
fmadd.d f13, f14, f15, f19, rmm
csrrs x17, fflags, x0
fround.s f16, f18, dyn
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x15
fence.i
div x13, x20, x16
addw x18, x19, x14
remu x17, x19, x15
sub x14, x14, x14
fence.i
c.lui x15, 0xfffe3
remuw x18, x16, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x18, x17
remw x17, x18, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f20, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 10(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x16, x16, x20
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x12)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
c.addi16sp sp, 16
li x12, 2415919057
sb x15, 10(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919063
c.ldsp x17, 0(sp)
remuw x17, x15, x13
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x13, x13, x17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x18, x16
srai x13, x13, 50
fle.d x18, f18, f20
csrrs x17, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 16(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f19, 0x1.0p-3
csrrs x20, fflags, x0
fmv.w.x f17, x19
csrrs x17, fflags, x0
fmaxm.s f20, f16, f16
csrrs x18, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 9(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4948469956031408478 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3177080620428381874 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
divu x15, x18, x19
fsgnjn.d f20, f19, f19
csrrs x18, fflags, x0
fcvt.lu.d x16, f17, dyn
csrrs x20, fflags, x0
mulw x18, x20, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup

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