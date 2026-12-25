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
li x13, 0xb6a248e7d5f5ae27
li x14, 0x8bdf486facdb174
li x15, 0x146a350f0e77695d
li x16, 0x209e63da0dba36dd
li x17, 0x229ef405a37e3be6
li x18, 0x68b29a8e9d8dc80b
li x19, 0x3f34e688c0ca7c7
li x20, 0x8563d60b62dd8317
li x8, 0xcf82a844dd836655
fmv.d.x f13, x8
li x8, 0x840ec57bcb5afc9
fmv.d.x f14, x8
li x8, 0x19c085509863ae6b
fmv.d.x f15, x8
li x8, 0xd4ee2e51d7c0b6b2
fmv.d.x f16, x8
li x8, 0x5b31f6eb693ed6ea
fmv.d.x f17, x8
li x8, 0x3218d7e7e7442614
fmv.d.x f18, x8
li x8, 0xabfb34857a5a6a3
fmv.d.x f19, x8
li x8, 0x829581f0a4d2bfae
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x97af64f4dd440709
sd x10, 0(x9)
li x10, 0xbbbfde08e6f872a7
sd x10, 8(x9)
li x10, 0x211a1cfd7594c66a
sd x10, 16(x9)
li x10, 0xb819db0f0cc7ed9c
sd x10, 24(x9)
li x10, 0x26ef8d91205f3560
sd x10, 32(x9)
li x10, 0x54a302da16534690
sd x10, 40(x9)
li x10, 0x578c39e99138dff1
sd x10, 48(x9)
li x10, 0x7d529cc957a42df2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f19, f13, f16, f17, rup
csrrs x18, fflags, x0
fround.s f14, f18, rmm
csrrs x15, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x9)
fence.i
divuw x17, x15, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x18, -2187860832738685999
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x16, time, x18
sltu x15, x17, x14
fli.d f17, 1.75
csrrs x18, fflags, x0
li x10, 2415919051
lbu x17, 3(x10)
fmadd.d f18, f20, f17, f17, dyn
csrrs x20, fflags, x0
fli.d f19, 0.75
csrrs x13, fflags, x0
fcvt.wu.s x19, f20, rmm
csrrs x13, fflags, x0
fcvt.l.s x19, f15, dyn
csrrs x20, fflags, x0
fcvt.s.d f13, f14, dyn
csrrs x20, fflags, x0
csrrwi x15, fcsr, 27
remu x19, x18, x16
li x12, 2415919069
lhu x19, 3(x12)
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.sub x15, x15
remw x15, x14, x14
fround.d f18, f14, rtz
csrrs x14, fflags, x0
div x16, x14, x16
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 9(x10)
csrrs x18, fflags, x0
sub x19, x13, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x20, fflags, x0
fnmsub.d f15, f19, f18, f18, rup
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x17, rmm
csrrs x14, fflags, x0
fmsub.s f20, f19, f17, f14, rmm
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fsgnjx.d f14, f19, f14
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x19
fence.i
fmin.d f19, f20, f20
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f20, f15, f17
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.w f19, x20
csrrs x18, fflags, x0
li x9, 2415919038
c.sw x15, 0(x9)
c.srli x13, 11
fmul.d f15, f17, f19, dyn
csrrs x20, fflags, x0
fnmsub.d f20, f16, f16, f19, rup
csrrs x13, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x14, -23
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x11)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
c.nop
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x19, x20, x17
fmaxm.d f14, f15, f14
csrrs x15, fflags, x0
fcvt.s.w f17, x19, rtz
csrrs x19, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x15, x15, x15
remw x13, x14, x15
divuw x13, x13, x19
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x20, x19, 1777
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 2(x8)
fdiv.s f18, f18, f16, rup
csrrs x14, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x12)
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 9(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.s f14, f18, f17, f19, rne
csrrs x19, fflags, x0
fence.i
mulhu x16, x16, x13
divuw x14, x16, x16
fence.i
fcvt.s.l f16, x14, rup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, dyn
csrrs x20, fflags, x0
li x12, 2415919044
c.lw x13, 16(x12)
li x8, 2415919035
c.lw x13, 12(x8)
fmin.s f19, f15, f18
csrrs x17, fflags, x0
fence.i
feq.d x14, f19, f19
csrrs x20, fflags, x0
fnmadd.s f18, f20, f15, f15, dyn
csrrs x17, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 14(x8)
fle.d x13, f13, f16
csrrs x18, fflags, x0
mulw x20, x14, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, -277
fmin.d f15, f13, f13
csrrs x15, fflags, x0
li x2, 2415919032
c.swsp x17, 8(sp)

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