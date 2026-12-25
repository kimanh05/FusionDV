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
li x13, 0x46a1cdd7fac33cb4
li x14, 0xf06581be6a98f534
li x15, 0xe11f618fdf5966ba
li x16, 0xb471205da7dc519f
li x17, 0xc0cb29c09a51875b
li x18, 0xd16785a44be56ce3
li x19, 0x465d86e5386fd392
li x20, 0x2ab1893294a9dd68
li x8, 0x58a49c584e1b5bcf
fmv.d.x f13, x8
li x8, 0xf17d1952f0daa73b
fmv.d.x f14, x8
li x8, 0xaa5427b69902c25e
fmv.d.x f15, x8
li x8, 0x376853a6f16f6e35
fmv.d.x f16, x8
li x8, 0x52c120827a7e061e
fmv.d.x f17, x8
li x8, 0xb5216dcdecb61412
fmv.d.x f18, x8
li x8, 0x508bc965ba118990
fmv.d.x f19, x8
li x8, 0xf4973a3e974cd5df
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1bd37ddce619a8f0
sd x10, 0(x9)
li x10, 0x23b4031652a23466
sd x10, 8(x9)
li x10, 0x6edcca6770de4d0c
sd x10, 16(x9)
li x10, 0x287b1a894f3666f6
sd x10, 24(x9)
li x10, 0xf4683bbfb8f213c3
sd x10, 32(x9)
li x10, 0x7b645f4b70783a3
sd x10, 40(x9)
li x10, 0x1a42230631b91a81
sd x10, 48(x9)
li x10, 0x734a6187dea0ede9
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
fsgnj.d f20, f19, f19
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srlw x17, x18, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x20, x14
fence.i
fence.i
li x15, -5314197231500934514
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x14, dscratch1, x15
fnmsub.d f18, f17, f20, f20, rtz
csrrs x14, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
and x18, x19, x18
fclass.s x13, f19
csrrs x19, fflags, x0
li x10, 2415919041
c.sd x14, 16(x10)
fmv.w.x f20, x13
csrrs x13, fflags, x0
fmv.w.x f18, x18
csrrs x13, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 13(x10)
csrrs x14, fflags, x0
remuw x18, x19, x20
srlw x14, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
c.and x14, x13
fcvt.lu.d x14, f19, rmm
csrrs x14, fflags, x0
fmul.d f17, f20, f14, dyn
csrrs x15, fflags, x0
fmsub.d f13, f14, f16, f15, dyn
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x18, x14
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 9(x8)
fmv.x.w x19, f15
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.slli x15, 12
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x17, x18
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 13(x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x14, x18, x19
li x12, 2415919036
flw f13, 6(x12)
csrrs x16, fflags, x0
fmaxm.d f18, f13, f13
csrrs x16, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x14, x18, 267
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f19, f13, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, -18
li x2, 2415919058
c.lwsp x14, 8(sp)
add x14, x20, x13
fence.i
feq.s x15, f14, f17
csrrs x13, fflags, x0
li x15, -9223372036854775796
csrrs x16, mcause, x15
fsqrt.s f17, f17, dyn
csrrs x14, fflags, x0
c.lui x20, 0x1a
sra x15, x15, x15
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x13, x20
fence ow, o
subw x15, x20, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 0(x10)
csrrs x19, fflags, x0
mulhsu x20, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.d f20, f17, f15
csrrs x17, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmax.d f16, f19, f16
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x18, x16
fmax.d f19, f16, f19
csrrs x16, fflags, x0
c.addw x13, x13
fnmadd.s f16, f16, f17, f17, rup
csrrs x17, fflags, x0
fminm.d f13, f18, f18
csrrs x15, fflags, x0
fence.i
fclass.d x13, f14
csrrs x13, fflags, x0
divu x14, x20, x14
fmadd.s f13, f13, f13, f14, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fle.s x20, f16, f19
csrrs x17, fflags, x0
c.nop
li x13, -1 # SDModel boundary_value: integer boundary operand
ori x18, x13, 2006
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x14, rup
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x17, x19
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 0(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
srl x14, x19, x15
fcvt.lu.s x14, f17, rne
csrrs x14, fflags, x0
fltq.s x15, f16, f14
csrrs x18, fflags, x0
fsgnjx.s f13, f16, f14
csrrs x16, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, -26
srai x17, x13, 59
csrrwi x19, dcsr, 9
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mul x17, x14, x17
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x14, x16, x20
c.ebreak
fcvt.lu.s x16, f20, dyn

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