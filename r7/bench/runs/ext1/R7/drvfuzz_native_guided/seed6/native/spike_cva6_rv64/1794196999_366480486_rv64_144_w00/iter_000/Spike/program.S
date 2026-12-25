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
li x13, 0x382f976e03bac00c
li x14, 0xa1e4be7cf3712c0
li x15, 0x14c1f6ae94f2fd7c
li x16, 0x78b675eec4fa337d
li x17, 0x1224a306da1ac1f7
li x18, 0x8777850e9446ba
li x19, 0x29223213566ce18b
li x20, 0x76172a0b92ea998d
li x8, 0x36eb86d19847869c
fmv.d.x f13, x8
li x8, 0xe4418dfa034fb484
fmv.d.x f14, x8
li x8, 0x7187bb936febccd8
fmv.d.x f15, x8
li x8, 0x3b3fc61601e4176f
fmv.d.x f16, x8
li x8, 0xf90ccd8b3655bfff
fmv.d.x f17, x8
li x8, 0xa38d44416abfb55f
fmv.d.x f18, x8
li x8, 0x17d3a5f0c80a12bf
fmv.d.x f19, x8
li x8, 0x991ca3996874565d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x309b82799a5e41d9
sd x10, 0(x9)
li x10, 0x4bf23895289f07e4
sd x10, 8(x9)
li x10, 0x4c437d6e1a0492c2
sd x10, 16(x9)
li x10, 0xb275206064e8c039
sd x10, 24(x9)
li x10, 0x1a771ee3e805526
sd x10, 32(x9)
li x10, 0xca0736b46aa84ede
sd x10, 40(x9)
li x10, 0x1275d7c2daf12590
sd x10, 48(x9)
li x10, 0x3ef50eb27d149312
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
sltu x13, x16, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.li x15, -20
feq.d x19, f15, f14
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 19
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x14, x14
c.addw x14, x13
fmin.d f15, f20, f16
csrrs x15, fflags, x0
fence.i
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, -6
li x2, 2415919033
c.sdsp x17, 16(sp)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x19, x17
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x10)
ori x16, x20, 760
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x10)
fminm.s f15, f14, f19
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919035
c.swsp x20, 4(sp)
xor x16, x19, x13
add x17, x15, x15
c.nop
fence.i
fence.i
fence.i
c.li x15, 21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.lu f15, x20, dyn
csrrs x14, fflags, x0
fcvt.l.s x14, f15, rne
csrrs x20, fflags, x0
slti x17, x14, 9
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
or x20, x18, x20
fcvt.w.s x20, f18, rtz
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x15, x18
csrrsi x20, time, 27
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x19, x19
fsgnj.s f14, f14, f20
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x19, x15
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 3(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -27
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x15, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x17, x18, 9
fdiv.s f14, f20, f20, rtz
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f18, f15, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.l f13, x17, dyn
csrrs x14, fflags, x0
flt.s x16, f16, f16
csrrs x18, fflags, x0
mul x17, x14, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x18, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.d f18, f15, f16
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x18, x15, 27
fence.i
fence.i
c.lui x15, 0x1c
fence.i
csrrsi x16, dcsr, 3
remuw x14, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f18, f17, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919071
c.ldsp x14, 8(sp)
fclass.d x14, f13
csrrs x18, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sub x18, x14, x20
fltq.s x17, f17, f16
csrrs x16, fflags, x0
csrrsi x14, mtval, 19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x19, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 6(x11)
fltq.s x14, f15, f16
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x17, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919050
sd x20, 5(x11)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 8(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f15, x16, dyn
csrrs x17, fflags, x0
fence.i
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x15, x16
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
fdiv.s f18, f18, f17, rdn
csrrs x15, fflags, x0
fmadd.d f18, f20, f14, f15, rdn
csrrs x13, fflags, x0
fnmadd.d f16, f19, f19, f19, rdn
csrrs x17, fflags, x0
fcvt.d.w f18, x19
csrrs x16, fflags, x0
csrrsi x20, mtval, 22
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjx.s f19, f15, f17
csrrs x16, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 15(x11)
fmul.d f17, f17, f20, rup
csrrs x13, fflags, x0
fsqrt.d f15, f15, rup
csrrs x20, fflags, x0
c.lui x19, 0xffff4
c.slli x16, 45
c.lui x14, 0xffff8
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x13, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x14, x13, 896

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