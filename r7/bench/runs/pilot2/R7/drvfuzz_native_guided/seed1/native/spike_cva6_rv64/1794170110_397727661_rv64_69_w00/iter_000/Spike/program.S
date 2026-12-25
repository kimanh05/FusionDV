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
li x13, 0xd79d08faf5a02647
li x14, 0xd7c30cd012d9748c
li x15, 0xee7d80b7912e2bff
li x16, 0xe2b6ee0619cd26ce
li x17, 0xc2ba69042c2d1537
li x18, 0x6dff79312f94b21a
li x19, 0x6733587dc2018b87
li x20, 0x239ffc882aec5c0c
li x8, 0xf915160a44b9da50
fmv.d.x f13, x8
li x8, 0x971f1b9bd1571a5d
fmv.d.x f14, x8
li x8, 0x2eb6116ab0a7cf47
fmv.d.x f15, x8
li x8, 0xca62f3a315bbe00f
fmv.d.x f16, x8
li x8, 0x9c114c823da7bebc
fmv.d.x f17, x8
li x8, 0x1f15d6bc4769bd81
fmv.d.x f18, x8
li x8, 0x58c0ccb8cd3e535
fmv.d.x f19, x8
li x8, 0xaef30d57473d1d5d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x55868dcd41c1c962
sd x10, 0(x9)
li x10, 0xdd3b2b2b38e145b2
sd x10, 8(x9)
li x10, 0xcde07fb184ce2b2f
sd x10, 16(x9)
li x10, 0x6b478534e39359eb
sd x10, 24(x9)
li x10, 0x9ed41358fabac95e
sd x10, 32(x9)
li x10, 0xbe14ca6d38c4410d
sd x10, 40(x9)
li x10, 0x684dd9639dc7d0bb
sd x10, 48(x9)
li x10, 0xab92f06a36db8902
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
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sub x20, x15, x13
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x9)
divw x13, x18, x20
fmin.s f18, f19, f20
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
fli.s f15, 0x1.0p-7
csrrs x14, fflags, x0
fcvt.d.w f19, x17
csrrs x19, fflags, x0
fcvt.s.d f16, f16, rmm
csrrs x19, fflags, x0
divuw x19, x13, x18
li x12, 2415919044
sb x17, 16(x12)
fence.i
fmv.w.x f13, x17
csrrs x16, fflags, x0
fmul.d f13, f14, f16, rtz
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.l f18, x16, rmm
csrrs x14, fflags, x0
fsgnjx.d f13, f18, f15
csrrs x19, fflags, x0
fsgnjn.s f13, f13, f15
csrrs x17, fflags, x0
fclass.d x19, f17
csrrs x20, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x12)
fence.i
fcvt.lu.s x20, f13, dyn
csrrs x20, fflags, x0
fence.i
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
remu x20, x20, x18
fmv.x.w x18, f20
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
csrrwi x15, frm, 3
c.addi16sp sp, 16
fcvt.d.lu f14, x20, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, 26
fminm.d f17, f15, f16
csrrs x14, fflags, x0
remu x20, x20, x13
feq.d x20, f16, f18
csrrs x13, fflags, x0
fcvt.d.wu f15, x17
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x19, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x16, x15, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f18, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x13, x19
srai x17, x16, 24
mulhu x17, x20, x13
mulhu x18, x19, x18
c.lui x14, 0x11
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
froundnx.d f17, f20, rup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x14, x16, -1405
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
xori x20, x15, 422
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x17, x14, x14
fnmsub.s f19, f20, f20, f15, rmm
csrrs x18, fflags, x0
csrrsi x14, frm, 2
li x17, 20
csrrs x15, fflags, x17
li x2, 2415919068
c.swsp x14, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x18, x19, x17
c.addiw x18, 5
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x15, -946
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3027987060 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 856832183 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f20, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f15, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.s f14, f16, dyn
csrrs x18, fflags, x0
divuw x14, x13, x15
fnmadd.d f15, f20, f18, f19, dyn
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x19, x17, x17
sraw x16, x20, x20
li x8, 2415919036
ld x15, 15(x8)
fence.i
li x9, 2415919060
sh x17, 2(x9)
c.mv x15, x13
flt.d x14, f20, f17
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x20
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 4(x12)
andi x20, x15, 1828
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2900340863 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1253471260 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f16, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f15, f17, f15
csrrs x13, fflags, x0
fle.s x17, f16, f17
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup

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