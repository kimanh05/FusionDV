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
li x13, 0x207504038665635c
li x14, 0xd9513845886bf8fb
li x15, 0xcdcf07ccf64e5ecc
li x16, 0x479d899dfc3c3a66
li x17, 0x333a064c655d33c5
li x18, 0x4500220fc27db1cf
li x19, 0x3cafabd72470b096
li x20, 0xcb57913fcd4b8299
li x8, 0x4971ac1d72535957
fmv.d.x f13, x8
li x8, 0xd31b8e891ea083db
fmv.d.x f14, x8
li x8, 0x6331444071626f97
fmv.d.x f15, x8
li x8, 0x4b322a0901b0b919
fmv.d.x f16, x8
li x8, 0xb94859d462a40e77
fmv.d.x f17, x8
li x8, 0xd745c862294e90dc
fmv.d.x f18, x8
li x8, 0x471321723e02d56
fmv.d.x f19, x8
li x8, 0x86607059b91f85a3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe7715a8ed03c7eeb
sd x10, 0(x9)
li x10, 0x5da8b590d78133cb
sd x10, 8(x9)
li x10, 0xe11a064ac95e09d9
sd x10, 16(x9)
li x10, 0x1dff1e1b8f86a8e5
sd x10, 24(x9)
li x10, 0xb3898d9390e4c680
sd x10, 32(x9)
li x10, 0x523eb203d3f14596
sd x10, 40(x9)
li x10, 0x108c5efbdf8ed583
sd x10, 48(x9)
li x10, 0x4cdde7e791ff33c7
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919057
c.lwsp x15, 8(sp)
fli.d f13, -1.0
csrrs x13, fflags, x0
fsgnjx.d f14, f20, f14
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
addw x16, x18, x16
fcvt.wu.d x20, f18, dyn
csrrs x15, fflags, x0
fcvt.w.s x20, f17, rdn
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slti x16, x18, 1318
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fleq.d x16, f17, f20
csrrs x20, fflags, x0
fsqrt.s f19, f19, dyn
csrrs x17, fflags, x0
fnmadd.s f16, f15, f20, f20, rne
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x17, x13
fnmsub.s f13, f20, f16, f16, rup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 3(x9)
csrrs x15, fflags, x0
csrrwi x18, fflags, 11
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrwi x19, fflags, 24
li x18, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x19
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x20, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f20, f14, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f15, f20, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x14, x20, x15
fence.i
fcvt.s.wu f17, x18, rne
csrrs x15, fflags, x0
slt x18, x18, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1142866136 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 637666630 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f18, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fcvt.w.d x17, f18, dyn
csrrs x16, fflags, x0
fcvt.s.lu f13, x16, rdn
csrrs x14, fflags, x0
c.or x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f17, f15, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.mv x15, x18
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x11)
fence.i
fence.i
fltq.s x17, f14, f13
csrrs x14, fflags, x0
remu x15, x14, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x20, x14
c.nop
li x9, 2415919053
sh x20, 3(x9)
addiw x16, x18, 1445
fence.i
remuw x14, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divuw x13, x17, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x14, x18, 17
fcvt.s.d f18, f14, dyn
csrrs x19, fflags, x0
li x10, 2415919045
sh x16, 7(x10)
fence.i
fminm.d f15, f19, f14
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x18
csrrs x18, fflags, x0
c.sub x15, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
c.slli x16, 48
li x10, 2415919068
sw x19, 10(x10)
flt.s x18, f18, f18
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x13
mulhu x16, x16, x19
slli x13, x15, 21
li x8, 2415919070
sd x16, 8(x8)
divuw x19, x20, x20
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 13(x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sll x18, x20, x19
srliw x20, x19, 11
fltq.d x17, f19, f16
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence ow, o
fence.i
xori x18, x18, -640
li x13, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fmsub.d f16, f17, f14, f18, rmm
csrrs x14, fflags, x0
c.sub x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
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