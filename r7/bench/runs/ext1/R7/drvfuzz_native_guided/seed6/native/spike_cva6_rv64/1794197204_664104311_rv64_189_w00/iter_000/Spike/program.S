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
li x13, 0x304210b4105527de
li x14, 0x140a01f9a7cd7ce0
li x15, 0x6ffbcf4616ef6f7a
li x16, 0x921517647d897d6b
li x17, 0x208bcc6df47d43fd
li x18, 0x27d7b6177f39e200
li x19, 0x19f08f0fe23566b8
li x20, 0xca90bee73799ee6b
li x8, 0x563efabe45ad3858
fmv.d.x f13, x8
li x8, 0x350f48fd72c5ff85
fmv.d.x f14, x8
li x8, 0x24cb6e6265a2623b
fmv.d.x f15, x8
li x8, 0xe04a5d78aa6cb650
fmv.d.x f16, x8
li x8, 0xdea5ce0e0765a1e0
fmv.d.x f17, x8
li x8, 0x77e6e0818b0fc1e1
fmv.d.x f18, x8
li x8, 0x224fe078214fcf58
fmv.d.x f19, x8
li x8, 0x79acf4374b0ede0c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf37d680819ba7ed2
sd x10, 0(x9)
li x10, 0x82aee1a592ba74d1
sd x10, 8(x9)
li x10, 0x762626badae46685
sd x10, 16(x9)
li x10, 0x3b8efc405f2202a8
sd x10, 24(x9)
li x10, 0x3babd0aadf65c632
sd x10, 32(x9)
li x10, 0x92f1738079bddc98
sd x10, 40(x9)
li x10, 0x86445b6c77069cdc
sd x10, 48(x9)
li x10, 0xfcbb2918bd914867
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
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x12)
c.nop
fadd.s f18, f15, f13, rmm
csrrs x15, fflags, x0
c.lui x14, 0xffffe
li x9, 2415919064
lb x19, 11(x9)
fltq.s x16, f18, f17
csrrs x18, fflags, x0
divu x16, x13, x20
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x13, x16
fcvt.d.s f14, f14
csrrs x15, fflags, x0
li x17, 8422692334144901648
csrrw x16, dpc, x17
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x14, x19
fle.d x13, f17, f13
csrrs x15, fflags, x0
fli.s f18, 0x1.0p-16
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x18, x16
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919044
c.lw x13, 12(x11)
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, rtz
csrrs x13, fflags, x0
c.addi x16, -8
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x19, x17
remw x14, x17, x15
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
fcvt.l.s x14, f13, rtz
csrrs x17, fflags, x0
fminm.s f20, f13, f16
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fmadd.s f15, f14, f13, f17, rne
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x17
csrrs x16, fflags, x0
li x11, 2415919059
sh x14, 2(x11)
fminm.s f16, f13, f14
csrrs x17, fflags, x0
fsgnjn.d f20, f18, f14
csrrs x16, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 11(x10)
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x11)
srlw x16, x16, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, dyn
csrrs x15, fflags, x0
mulw x16, x14, x13
fround.d f19, f16, dyn
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x18, x20, -225
fcvt.w.d x18, f13, rne
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x18, rup
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f17, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 11(x11)
csrrs x13, fflags, x0
mulh x16, x17, x13
li x14, -5697284054827189243
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x16, mtval, x14
fcvt.l.d x15, f13, rtz
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x15, 56
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrs x19, fcsr, x15
fence.i
divu x13, x19, x16
fence.i
srli x20, x14, 21
c.srai x14, 9
li x8, 2415919038
lbu x20, 13(x8)
csrrwi x16, fflags, 28
fmsub.d f18, f14, f16, f15, dyn
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1177115820569453169 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8529707110958069783 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
remw x20, x19, x14
li x9, 2415919064
fsw f14, 15(x9)
csrrs x17, fflags, x0
srl x19, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x18, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sra x13, x19, x18
li x13, 22
csrrc x16, mcause, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x14, x13, x14
fcvt.s.l f16, x14, rmm
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x18, x20
fleq.s x19, f13, f17
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x18, 4
add x16, x17, x14
flt.s x13, f15, f17
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x19, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x20
csrrs x19, fflags, x0
fmadd.s f13, f17, f17, f15, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x15, x17
fsgnjx.s f19, f16, f19
csrrs x14, fflags, x0
fmin.s f16, f17, f15
csrrs x16, fflags, x0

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