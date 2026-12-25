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
li x13, 0xdda02861ca8f1741
li x14, 0xb5a2db571dac61d5
li x15, 0xf15a537d8a75ca0b
li x16, 0xe253bc4692e1bd3e
li x17, 0xcb51e037d035f560
li x18, 0x5214356393625038
li x19, 0xcb4c0a0e33e113b0
li x20, 0xd52986407d6e07bc
li x8, 0xb7a5cd7cd8bb3242
fmv.d.x f13, x8
li x8, 0x2f5bd5eac0e752af
fmv.d.x f14, x8
li x8, 0x28529e37d77d564d
fmv.d.x f15, x8
li x8, 0x4bd9d5f1b1214bae
fmv.d.x f16, x8
li x8, 0x16caafb19ed4d5e1
fmv.d.x f17, x8
li x8, 0x4b01e57496ace609
fmv.d.x f18, x8
li x8, 0x9bf35f401d74e791
fmv.d.x f19, x8
li x8, 0xe0e7307f4214427a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x174add6506539ef4
sd x10, 0(x9)
li x10, 0x339fce039a5fbd6d
sd x10, 8(x9)
li x10, 0xd994c999e07c8fd4
sd x10, 16(x9)
li x10, 0x66974957cd9b397d
sd x10, 24(x9)
li x10, 0x523b069353d0ddba
sd x10, 32(x9)
li x10, 0xea0bd606ac4a647f
sd x10, 40(x9)
li x10, 0x730ebefaeb7b1cd6
sd x10, 48(x9)
li x10, 0x95b137e8c1481fcc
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 6928544159317072060 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x16, x20, x18
rem x18, x15, x13
li x2, 2415919066
c.ldsp x18, 0(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x19, x14
li x9, 2415919070
c.ld x15, 16(x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x13
c.sub x13, x13
fltq.s x20, f16, f14
csrrs x13, fflags, x0
fence.i
fmaxm.d f13, f13, f13
csrrs x13, fflags, x0
fmaxm.d f17, f20, f20
csrrs x17, fflags, x0
c.slli x13, 62
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x18, f19, f13
csrrs x16, fflags, x0
fence.i
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 5(x12)
li x9, 2415919064
lhu x13, 15(x9)
divu x15, x14, x13
csrrwi x14, dcsr, 5
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f20, 0x1.0p-3
csrrs x15, fflags, x0
c.addw x14, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x18, x16, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addi x15, x18, -1779
fcvt.lu.d x13, f20, rmm
csrrs x15, fflags, x0
divu x18, x16, x15
fsgnjx.s f16, f14, f14
csrrs x18, fflags, x0
fltq.d x15, f15, f19
csrrs x17, fflags, x0
fence.i
fltq.s x13, f14, f17
csrrs x14, fflags, x0
sub x14, x18, x17
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f16, f18, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x19, mcause, 8
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fleq.d x14, f16, f20
csrrs x20, fflags, x0
fminm.d f13, f15, f16
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sraw x15, x18, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -17
c.srli x14, 2
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f18, f16, f20, rmm
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x8)
mulhsu x16, x20, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x17, dyn
csrrs x18, fflags, x0
fcvt.s.w f18, x15, rtz
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sub x13, x20, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltiu x20, x14, 1744
fdiv.d f16, f14, f14, dyn
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srl x16, x16, x13
c.slli x14, 21
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 33
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 0(x11)
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 0(x8)
csrrs x14, fflags, x0
fcvt.wu.s x19, f13, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 7059118232577133416 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -7216712895149852580 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f14, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
slli x14, x18, 21
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f18, f13, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.d f17, f14, f14
csrrs x18, fflags, x0
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.s x19, f16, f13
csrrs x14, fflags, x0
mulhu x13, x17, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x17, x20, x16
remuw x15, x15, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f18, f16, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x20, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 889296394 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x8, 2415919033
lw x19, 2(x8)
fltq.d x17, f15, f18
csrrs x15, fflags, x0
slt x14, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919040
c.ld x14, 0(x8)
xori x18, x13, -133
c.subw x15, x14
divuw x14, x14, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x14, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0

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