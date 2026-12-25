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
li x13, 0x6673adb78f535f30
li x14, 0x54f8e3ac10565afc
li x15, 0xf587d458c81ad8bf
li x16, 0x40893463d5f5e992
li x17, 0x8fac072b38b3de1
li x18, 0x991012639a1f82bd
li x19, 0x544b7cfd85cc9b16
li x20, 0xe6e8a21432e02569
li x8, 0xe5b830e2af8dbf63
fmv.d.x f13, x8
li x8, 0xb91c839706fc06c9
fmv.d.x f14, x8
li x8, 0xe310dc189a6644d4
fmv.d.x f15, x8
li x8, 0x6203e34b37224e85
fmv.d.x f16, x8
li x8, 0x7a4ab4592d8d302b
fmv.d.x f17, x8
li x8, 0x847b7c29364e62f6
fmv.d.x f18, x8
li x8, 0x199ff0768f8e3709
fmv.d.x f19, x8
li x8, 0x627f0b89c7df6819
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe0abce806c92a10e
sd x10, 0(x9)
li x10, 0x9656951210bc6556
sd x10, 8(x9)
li x10, 0x55aabbfc8d52bce7
sd x10, 16(x9)
li x10, 0xc044b212c6dc9b44
sd x10, 24(x9)
li x10, 0xbbd44196d6ac1b72
sd x10, 32(x9)
li x10, 0xa0daf842c2f641d5
sd x10, 40(x9)
li x10, 0x39462a983a4e00cd
sd x10, 48(x9)
li x10, 0xde00f284d7c98fdc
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
fence.i
fround.s f18, f18, dyn
csrrs x13, fflags, x0
c.andi x15, 5
sltu x19, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x20, instret, 14
rem x14, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x18, x19, x13
flt.s x13, f18, f16
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.d f20, f18, f19, f19, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fmax.d f15, f18, f16
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x9)
fmaxm.d f18, f17, f18
csrrs x18, fflags, x0
divuw x19, x16, x18
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f14, f17, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add x20, x15, x17
c.li x19, 27
mulw x19, x16, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fcvt.s.w f19, x20, rup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x16, fflags, x0
fence.i
fence.i
c.addw x13, x13
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x9)
mulhu x15, x20, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
srai x18, x20, 21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.w x14, f18
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x13, x16, x19
fmax.s f15, f17, f13
csrrs x16, fflags, x0
srl x16, x19, x13
sra x15, x19, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x17, x16, 8
fminm.s f15, f19, f14
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f14, f16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrci x17, fcsr, 17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1317456741 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3204369214 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f15, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f18, 0.75
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x17
fence.i
fsgnjx.d f20, f17, f14
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x18, x18
fsqrt.s f17, f20, rup
csrrs x18, fflags, x0
srai x20, x17, 41
fminm.s f17, f17, f19
csrrs x19, fflags, x0
mulh x18, x15, x16
fcvt.d.w f19, x13
csrrs x18, fflags, x0
fcvt.lu.s x15, f18, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f20, f19, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x19, x19, 191
remuw x18, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
or x17, x18, x16
mul x17, x20, x19
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.xor x15, x15
fence.i
fleq.s x14, f16, f18
csrrs x13, fflags, x0
fence.i
remu x20, x13, x17
fence.tso
fnmsub.d f19, f20, f20, f17, rup
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x17
fence.i
fmin.s f16, f15, f14
csrrs x13, fflags, x0
c.addiw x17, -10
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
srlw x14, x16, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x19, fflags, x0
fsub.s f14, f15, f14, rmm
csrrs x16, fflags, x0
fence.tso
fcvt.l.s x15, f14, rdn
csrrs x19, fflags, x0
fsub.s f14, f20, f16, rtz
csrrs x20, fflags, x0
li x16, -257196351011267572
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrs x14, dpc, x16
c.sub x14, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 42
fmax.d f19, f17, f17
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x13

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