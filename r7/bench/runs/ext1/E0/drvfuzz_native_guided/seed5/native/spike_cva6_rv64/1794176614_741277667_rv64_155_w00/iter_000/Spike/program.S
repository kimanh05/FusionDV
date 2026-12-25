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
li x13, 0xca30ddbfb97057ce
li x14, 0xf78cacf7ceead4c0
li x15, 0x7ed8d27049ca6c7a
li x16, 0xc804db09cbd6b01a
li x17, 0x4bbc7dfc4cf539d2
li x18, 0x960bf8b206cd5ab7
li x19, 0xf5ad1bf6e7fa4430
li x20, 0x36574039521f7580
li x8, 0x9e40e3bba6fa72e7
fmv.d.x f13, x8
li x8, 0xad3069674c8cdf4d
fmv.d.x f14, x8
li x8, 0xe38e0051a8ed51f1
fmv.d.x f15, x8
li x8, 0x1e77b7f959eb2ad1
fmv.d.x f16, x8
li x8, 0x9d38864dd1df0135
fmv.d.x f17, x8
li x8, 0x7345511b2e15c84
fmv.d.x f18, x8
li x8, 0xb45168b8c7084464
fmv.d.x f19, x8
li x8, 0x75d8432dd033f708
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x410fe168c4913926
sd x10, 0(x9)
li x10, 0xcff7cd115d8d16b5
sd x10, 8(x9)
li x10, 0x7b27debb99e2beb0
sd x10, 16(x9)
li x10, 0xfabc2f60fbde0ae4
sd x10, 24(x9)
li x10, 0x9582273dd69a2ca4
sd x10, 32(x9)
li x10, 0xfaf5d953ea3ce3da
sd x10, 40(x9)
li x10, 0x58196839a35693d8
sd x10, 48(x9)
li x10, 0x58d560b5c3acf923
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
fmv.w.x f14, x14
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x2, 2415919059
c.ldsp x19, 0(sp)
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x20, x17
fence.i
fnmsub.s f16, f16, f18, f14, rmm
csrrs x20, fflags, x0
c.lui x19, 0xfffe2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, dyn
csrrs x18, fflags, x0
fsgnjn.s f13, f19, f20
csrrs x18, fflags, x0
li x8, 2415919063
c.lw x13, 16(x8)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 8(x12)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 8(sp)
fcvt.s.d f17, f15, rmm
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x15, x18, 700
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x15, x16
csrrsi x14, dscratch0, 15
fmax.s f19, f18, f18
csrrs x17, fflags, x0
fclass.s x16, f13
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 15(x10)
div x18, x15, x20
divu x14, x16, x14
fltq.s x13, f17, f15
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x13, x15
remw x20, x13, x16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f15, f16, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.xor x13, x14
fdiv.d f14, f14, f17, dyn
csrrs x13, fflags, x0
slti x19, x13, -173
c.mv x17, x13
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x11)
fcvt.l.s x16, f19, rup
csrrs x17, fflags, x0
fmsub.s f19, f17, f17, f19, rdn
csrrs x18, fflags, x0
c.add x20, x17
fminm.s f18, f14, f16
csrrs x15, fflags, x0
fle.s x17, f17, f20
csrrs x18, fflags, x0
fcvt.lu.d x17, f17, rup
csrrs x16, fflags, x0
fcvt.d.wu f20, x13
csrrs x14, fflags, x0
fclass.s x13, f14
csrrs x17, fflags, x0
fsgnjx.s f20, f13, f20
csrrs x19, fflags, x0
mul x14, x19, x13
fltq.d x17, f18, f19
csrrs x18, fflags, x0
fsgnj.d f18, f19, f18
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x18, 52
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f18, f14, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
remuw x18, x14, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
slti x17, x14, 1694
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x9)
li x10, 2415919057
lb x16, 8(x10)
c.xor x13, x14
csrrwi x20, mscratch, 25
flt.d x14, f20, f15
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 57
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x18
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 8(x9)
csrrs x15, fflags, x0
fleq.d x14, f17, f19
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x15
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 12(x12)
fence.i
fli.d f15, 1.0
csrrs x20, fflags, x0
fmaxm.d f17, f20, f16
csrrs x15, fflags, x0
fcvt.s.w f15, x15, rup
csrrs x14, fflags, x0
fence.i
fleq.s x17, f14, f13
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x18, x20, x16
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 27
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x17
csrrs x16, fflags, x0
fmadd.d f13, f19, f18, f16, rne
csrrs x16, fflags, x0
li x15, -4911334634579859352
csrrc x15, time, x15
c.addiw x18, 4
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 46
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, 21
li x12, 2415919054
lhu x16, 16(x12)
fcvt.lu.d x15, f15, dyn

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