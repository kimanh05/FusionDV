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
li x13, 0x52eb4c3671329a21
li x14, 0x7b393ce311dbe24
li x15, 0x3b22a8765dabe477
li x16, 0xa2e5d110f1918b7f
li x17, 0x8097d1e08a6d39cc
li x18, 0xc49dee06478a8ae4
li x19, 0x41547347d3f0128f
li x20, 0x4f5e10305cfa6d34
li x8, 0xb5e2b2e9877b511e
fmv.d.x f13, x8
li x8, 0x5e79a83ea567596a
fmv.d.x f14, x8
li x8, 0x58fad641756b3adc
fmv.d.x f15, x8
li x8, 0x4bcc38544fe15d81
fmv.d.x f16, x8
li x8, 0x2680b81c1b507f9f
fmv.d.x f17, x8
li x8, 0x47931396ad42d09b
fmv.d.x f18, x8
li x8, 0xa117083c0cae23e1
fmv.d.x f19, x8
li x8, 0x7c288e0e73d82d88
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf05ea32a87e7fb48
sd x10, 0(x9)
li x10, 0x5d9491513cd9cb88
sd x10, 8(x9)
li x10, 0xe5ae70fabf575cb4
sd x10, 16(x9)
li x10, 0x910aba60acec1242
sd x10, 24(x9)
li x10, 0x45aa7f3184b3244f
sd x10, 32(x9)
li x10, 0xf1653aa68cf663a
sd x10, 40(x9)
li x10, 0x84d2b07650d9b805
sd x10, 48(x9)
li x10, 0x3c2423c8d9d01c1f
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
lui x19, 651264
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 6(x11)
csrrs x13, fflags, x0
fmaxm.s f15, f17, f15
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.slli x17, 63
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 8(x12)
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
andi x13, x19, 1434
lui x17, 950272
fcvt.l.d x19, f19, rup
csrrs x15, fflags, x0
remu x13, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x18, x13, 33
li x10, 2415919060
fld f15, 12(x10)
csrrs x14, fflags, x0
fcvt.w.s x16, f18, rmm
csrrs x20, fflags, x0
li x2, 2415919040
c.sdsp x15, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6858014166593869060
csrrs x14, dpc, x15
mulh x14, x20, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 46
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, 22
c.ebreak
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, rtz
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, rdn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -23
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x17, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 428052276443458843
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x18, dscratch1, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
addw x14, x15, x13
c.andi x14, -15
li x11, 2415919055
c.sw x13, 12(x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, rtz
csrrs x17, fflags, x0
c.xor x13, x13
fence.i
sll x14, x18, x17
c.lui x13, 0xffff1
lui x15, 712704
divu x14, x14, x20
fence.tso
rem x16, x16, x16
fence.i
fence.i
fence or, iow
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f16, f14, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.s x13, f20, dyn
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x14, x13, x18
mulhsu x13, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.d f18, f18, f19
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x16, -8
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -21
fltq.s x16, f16, f20
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, rmm
csrrs x15, fflags, x0
fmax.s f15, f20, f18
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
div x20, x14, x17
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x16
fcvt.w.s x20, f19, dyn
csrrs x14, fflags, x0
fcvt.s.lu f18, x16, dyn
csrrs x13, fflags, x0
fence.i
remuw x13, x20, x15
fence.i
mulhu x14, x18, x16
fsgnjx.s f17, f17, f17
csrrs x16, fflags, x0
remuw x17, x16, x17
and x14, x16, x16
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.addi x20, 1
csrrci x14, dcsr, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x13, x20, x14
c.srli x14, 13
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x13, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x15
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 14(x9)
csrrs x13, fflags, x0
fnmadd.d f16, f13, f16, f18, rmm
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sll x17, x17, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x18, f16, f15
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