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
li x13, 0x1357a9a472954d3
li x14, 0xe0cff1f63cbd0da9
li x15, 0xab78c71aeb9d004d
li x16, 0x4799f52968fee298
li x17, 0x8a3dad49484950f8
li x18, 0xa05a1a17d1c6ff4c
li x19, 0x13a557429759536a
li x20, 0x2f91d23605c79a67
li x8, 0x3c771fc7c12b08eb
fmv.d.x f13, x8
li x8, 0xaa9a832f4629e788
fmv.d.x f14, x8
li x8, 0x5af8188985e9a6c7
fmv.d.x f15, x8
li x8, 0xa9f0cb31c8957d0
fmv.d.x f16, x8
li x8, 0x7086415eef697e28
fmv.d.x f17, x8
li x8, 0x2db05e5a1111593d
fmv.d.x f18, x8
li x8, 0xb41fe9dffa16adf8
fmv.d.x f19, x8
li x8, 0x15fee1c241dec4e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfdc0cbf7c1972e16
sd x10, 0(x9)
li x10, 0xbb2ef01c6380af89
sd x10, 8(x9)
li x10, 0xb9c177eddf5fd88a
sd x10, 16(x9)
li x10, 0x46d92e99294e82c1
sd x10, 24(x9)
li x10, 0x22cef07c10b8f0ca
sd x10, 32(x9)
li x10, 0x7eecbb3d39ce8246
sd x10, 40(x9)
li x10, 0xe1b94835d7d844a0
sd x10, 48(x9)
li x10, 0x99c4ee2eaa2ce768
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
remuw x15, x13, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x17
fltq.d x15, f14, f15
csrrs x14, fflags, x0
mulhsu x14, x15, x14
fmaxm.s f13, f16, f13
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x15, x20
fle.d x18, f17, f18
csrrs x19, fflags, x0
srli x18, x18, 62
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 20
c.srai x13, 32
li x8, 2415919055
c.sw x13, 16(x8)
c.addi16sp sp, 16
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x20
fence.i
feq.s x18, f19, f16
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x15
c.li x14, 16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fsgnjx.d f20, f17, f15
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x14, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f20, f18, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3939311940 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2728133218 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
srlw x19, x19, x16
li x10, 2415919063
lw x16, 2(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.andi x13, 27
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x19, x13, 25
li x8, 2415919048
c.lw x14, 16(x8)
li x2, 2415919049
c.lwsp x13, 16(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
rem x15, x14, x20
slti x17, x15, -1850
fnmadd.s f14, f14, f18, f18, dyn
csrrs x20, fflags, x0
fmsub.d f17, f14, f15, f17, rdn
csrrs x19, fflags, x0
c.ebreak
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4981513126723149915 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sra x13, x16, x20
fence.tso
froundnx.s f19, f19, dyn
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x13, x15
fadd.d f20, f18, f18, dyn
csrrs x15, fflags, x0
c.and x13, x14
sltiu x15, x17, -1366
fsqrt.d f17, f17, rne
csrrs x19, fflags, x0
fcvt.w.s x19, f18, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -8109626255009131853 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -6718792097793380202 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f14, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f18, x16, dyn
csrrs x14, fflags, x0
add x14, x14, x14
fcvtmod.w.d x20, f15, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fminm.d f13, f18, f15
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
or x16, x15, x20
fminm.d f17, f20, f16
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 26
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.s f20, f18, f19, rdn
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xor x19, x16, x19
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x16, dyn
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x18, x16
fminm.s f14, f17, f19
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x19
fminm.d f18, f14, f17
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slti x14, x20, 1444
li x20, -6247758246584099013
csrrs x15, instret, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x20
fnmadd.s f14, f20, f17, f13, rtz
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x18, x13
li x9, 2415919065
fld f13, 5(x9)
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 34
fence.i
c.or x13, x14
li x12, 2415919061
c.lw x13, 8(x12)
fence.i
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x12)
fence.i
fcvt.wu.d x17, f15, rne
csrrs x18, fflags, x0
lui x17, 733184
fcvt.w.s x20, f20, rmm
csrrs x15, fflags, x0
divu x19, x15, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.andi x14, -10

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