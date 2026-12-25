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
li x13, 0x654cdc9d2dd6d60d
li x14, 0xa40fad23b6a19fee
li x15, 0x76bff94190d56d4e
li x16, 0x859988edcf6efb3b
li x17, 0x66661e5733312720
li x18, 0xb47b4c2d3f838d6b
li x19, 0x2e2235e8bd6b0d1c
li x20, 0x35d5b6a94c420567
li x8, 0xce3fca1e762934f7
fmv.d.x f13, x8
li x8, 0x6065bb7a0346ef46
fmv.d.x f14, x8
li x8, 0xab8d1b20f5368bda
fmv.d.x f15, x8
li x8, 0xc56bda2c2695a814
fmv.d.x f16, x8
li x8, 0x3b4ce3e32f85a88e
fmv.d.x f17, x8
li x8, 0xdc849a600e642357
fmv.d.x f18, x8
li x8, 0x24100738d6a62e47
fmv.d.x f19, x8
li x8, 0xb7f1c112168ec7f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1a4c8d2b07cbdb1c
sd x10, 0(x9)
li x10, 0x19f09889e3bb998
sd x10, 8(x9)
li x10, 0xbbd7385ccfa36ac
sd x10, 16(x9)
li x10, 0x857d659e56f78335
sd x10, 24(x9)
li x10, 0x12925534e1e68167
sd x10, 32(x9)
li x10, 0x33c1f153cb0fdb6c
sd x10, 40(x9)
li x10, 0x36f578930cfa81e4
sd x10, 48(x9)
li x10, 0x8527b9cad59cd74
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
fmv.x.w x16, f20
csrrs x16, fflags, x0
fence.i
lui x19, 483328
flt.d x13, f19, f16
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f15, f16, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f19, inf
csrrs x20, fflags, x0
li x16, -8002328887276939209
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x16, mtval, x16
froundnx.s f17, f13, rne
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x16
fence.i
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x13, x20
fminm.s f16, f20, f19
csrrs x18, fflags, x0
fence.i
mul x13, x14, x14
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 1(x9)
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 0(x8)
c.and x15, x14
c.nop
li x9, 2415919068
c.lw x15, 12(x9)
li x2, 2415919070
c.sdsp x19, 0(sp)
li x11, 2415919047
lb x13, 8(x11)
fence.i
fmv.x.d x18, f15
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x16, x16, x20
li x11, 2415919040
fld f17, 3(x11)
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slt x20, x18, x16
fmaxm.s f15, f14, f20
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slti x18, x17, 901
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x13
fence.i
fence.tso
froundnx.s f20, f18, rup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x19, x18, x18
li x16, -6026848750484726676
csrrs x18, mtval, x16
c.addiw x18, 27
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x19, x14
li x10, 2415919045
flw f19, 11(x10)
csrrs x15, fflags, x0
fence.i
fcvt.lu.s x16, f17, rne
csrrs x17, fflags, x0
fcvtmod.w.d x16, f19, rtz
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli x19, x19, 29
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
remu x13, x13, x14
fleq.d x15, f14, f18
csrrs x18, fflags, x0
andi x15, x15, -646
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, rmm
csrrs x16, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 3(x10)
csrrs x16, fflags, x0
fmaxm.s f14, f17, f17
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x14, x13, -1129
fsgnjn.d f19, f18, f18
csrrs x17, fflags, x0
fsgnjx.s f15, f14, f18
csrrs x19, fflags, x0
fminm.d f13, f17, f14
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 620023398 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3058485337 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f20, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x17, x15, x19
c.li x17, 22
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4132960759 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f15, 1.0
csrrs x16, fflags, x0
divw x17, x14, x19
fence.i
fnmadd.d f14, f18, f14, f14, dyn
csrrs x19, fflags, x0
csrrwi x20, mcause, 17
fence.i
fence.i
c.ebreak
fence w, or
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x15, 50
c.lui x18, 0xfffe2
sra x18, x14, x15
li x18, 8441366477832710925
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x20, mtval2, x18
fmv.d.x f17, x13
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, rup
csrrs x15, fflags, x0
mul x16, x18, x20
fcvt.lu.s x20, f18, dyn
csrrs x13, fflags, x0
srlw x19, x17, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
srliw x17, x13, 28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.d x13, f20, dyn
csrrs x20, fflags, x0
c.li x16, 18
c.addi16sp sp, 16
fmadd.s f20, f19, f19, f17, dyn
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slti x14, x13, 604
divuw x15, x19, x13
c.subw x13, x14
fmsub.d f18, f14, f14, f18, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x13
c.li x17, 30
fence.i
fmaxm.s f17, f20, f15
csrrs x13, fflags, x0
srli x20, x17, 6
divuw x18, x16, x17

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