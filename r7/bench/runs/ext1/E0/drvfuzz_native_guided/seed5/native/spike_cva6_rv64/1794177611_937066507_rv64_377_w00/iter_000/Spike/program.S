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
li x13, 0x7c3c0a213e8710be
li x14, 0x81935f5d7319f6ca
li x15, 0xc62db587c61f1ac9
li x16, 0x441d8cb017d4e4c1
li x17, 0x3d89d9f3103af595
li x18, 0x9f527afedf292866
li x19, 0xe7c4cf43e109211f
li x20, 0x7a14b8929a49990c
li x8, 0xa1c015472d134a7f
fmv.d.x f13, x8
li x8, 0x161a44bc9cfabf2f
fmv.d.x f14, x8
li x8, 0xa91ef124a4a6861e
fmv.d.x f15, x8
li x8, 0x61b7cde9dc5e5da4
fmv.d.x f16, x8
li x8, 0xa16d491e6021aa97
fmv.d.x f17, x8
li x8, 0x2884d8c6767ff922
fmv.d.x f18, x8
li x8, 0x623f5ef5811d59cf
fmv.d.x f19, x8
li x8, 0x35eb75ad2bd0da43
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x74f3f73063365cee
sd x10, 0(x9)
li x10, 0x627a3753cb94c851
sd x10, 8(x9)
li x10, 0x21375bc57ea4802
sd x10, 16(x9)
li x10, 0xfe8df12c8cda907a
sd x10, 24(x9)
li x10, 0xd8f35d86c0e2e622
sd x10, 32(x9)
li x10, 0xbf5edce496227f79
sd x10, 40(x9)
li x10, 0x46a6b47932e320c3
sd x10, 48(x9)
li x10, 0xce7ebbc54aee6798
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
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addi x13, x17, 1868
fmaxm.s f13, f13, f18
csrrs x16, fflags, x0
li x8, 2415919062
lh x19, 16(x8)
fnmsub.d f16, f16, f20, f14, rtz
csrrs x14, fflags, x0
c.or x13, x14
li x8, 2415919041
flw f20, 16(x8)
csrrs x15, fflags, x0
li x15, 107261849566093528
csrrc x20, dscratch0, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
srliw x15, x19, 29
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x18, x19
sltu x19, x13, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x15, x20, x15
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 10(x9)
fcvt.d.l f20, x13, rtz
csrrs x14, fflags, x0
li x10, 2415919069
sb x13, 12(x10)
fcvt.wu.d x17, f20, dyn
csrrs x18, fflags, x0
fle.s x18, f17, f14
csrrs x20, fflags, x0
fence.i
c.nop
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x15, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 9(x8)
csrrs x18, fflags, x0
fsgnjn.s f16, f20, f16
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x15, x18
fdiv.s f17, f20, f15, rmm
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
and x20, x13, x18
c.srai x13, 32
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x13, x19
li x11, 2415919065
c.sw x15, 0(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x19, x18, 27
c.ebreak
c.mv x18, x14
li x15, 4
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrs x18, frm, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x13, x20, 29
divu x14, x17, x19
fnmadd.s f19, f16, f14, f13, rne
csrrs x18, fflags, x0
sraiw x17, x20, 15
c.nop
li x10, 2415919047
lb x16, 3(x10)
fence.i
div x16, x19, x16
fcvt.lu.s x16, f14, dyn
csrrs x14, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 12(sp)
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, rdn
csrrs x14, fflags, x0
remw x16, x16, x14
fence.i
div x18, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.d f15, f20, f14, dyn
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srai x13, x18, 2
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
remuw x17, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f16, f17, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f16, f17, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x9)
sra x17, x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2982910894 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2106163077 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x15, f14, f19
csrrs x15, fflags, x0
c.addiw x15, 10
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x18, f20, f19
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.s x14, f14, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.wu f17, x14, rne
csrrs x16, fflags, x0
divw x14, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 3770661504489979336
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x14, dpc, x20
fcvt.wu.d x16, f19, rtz
csrrs x19, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 39
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f15, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
addw x20, x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
flt.d x18, f18, f14
csrrs x18, fflags, x0
div x13, x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f16, f17, dyn
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
srl x18, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhsu x13, x16, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x13
fence.i
fcvt.lu.s x17, f19, rdn
csrrs x18, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 12(x11)
csrrs x20, fflags, x0
c.srli x13, 20
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup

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