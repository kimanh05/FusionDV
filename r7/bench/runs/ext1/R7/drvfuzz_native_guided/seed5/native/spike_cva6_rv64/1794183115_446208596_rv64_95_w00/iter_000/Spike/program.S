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
li x13, 0x1b0d304a3e07caf3
li x14, 0xfb3c6caf6eeb60e5
li x15, 0x4d1c75eb6f57ee7e
li x16, 0xeb373fba6ea9703c
li x17, 0xfdb5b79037841bd0
li x18, 0xee15497670999bc1
li x19, 0x5d6fc2ab90bb6449
li x20, 0x783b421123a3a5c2
li x8, 0x4d5a4ffd3d346d0c
fmv.d.x f13, x8
li x8, 0x506630a96a9af523
fmv.d.x f14, x8
li x8, 0x6b6e0aafba121b51
fmv.d.x f15, x8
li x8, 0xb68955a19e955007
fmv.d.x f16, x8
li x8, 0xf8a68221f8b7686b
fmv.d.x f17, x8
li x8, 0x8140377c297c1804
fmv.d.x f18, x8
li x8, 0xf394b5996457e905
fmv.d.x f19, x8
li x8, 0xf0dcd7a414fc3be7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe07265430c39a1ca
sd x10, 0(x9)
li x10, 0xb0454d012bd6ccc9
sd x10, 8(x9)
li x10, 0x882d543b3d0b6176
sd x10, 16(x9)
li x10, 0x2592c9b3789f5f06
sd x10, 24(x9)
li x10, 0xbc768f86c5a3a991
sd x10, 32(x9)
li x10, 0xe2a17e77c276635b
sd x10, 40(x9)
li x10, 0xb6f50f53dcd95c81
sd x10, 48(x9)
li x10, 0x2bf13888bcbc4b17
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
addw x14, x16, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x14
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x15, x13
fsgnjn.d f19, f19, f19
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.s x15, f14, rne
csrrs x13, fflags, x0
c.srli x13, 58
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 10(x11)
fsub.s f13, f17, f16, rmm
csrrs x16, fflags, x0
fence.i
fltq.s x19, f14, f14
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x15, x16
flt.s x19, f20, f18
csrrs x15, fflags, x0
fsgnjn.d f13, f15, f18
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 7
li x13, 0 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x20
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 13(x8)
fsub.s f18, f14, f18, dyn
csrrs x13, fflags, x0
fmax.s f19, f16, f19
csrrs x14, fflags, x0
csrrwi x13, dscratch1, 30
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 50
fround.d f20, f13, rdn
csrrs x15, fflags, x0
li x8, 2415919064
fsd f19, 16(x8)
csrrs x17, fflags, x0
mulw x18, x20, x16
fence.i
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x10)
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x18, x17
csrrci x18, dcsr, 24
fmin.d f17, f18, f15
csrrs x16, fflags, x0
c.andi x14, 10
c.or x15, x13
li x15, 1107340740
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrw x17, dcsr, x15
fleq.d x14, f17, f14
csrrs x13, fflags, x0
fence.i
flt.s x16, f20, f17
csrrs x14, fflags, x0
fcvt.wu.d x16, f13, rup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.l f14, x17, dyn
csrrs x13, fflags, x0
c.sub x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
mulw x19, x19, x18
c.lui x16, 0xfffe0
c.xor x14, x15
fmsub.s f18, f20, f18, f20, rdn
csrrs x13, fflags, x0
fmaxm.s f15, f20, f18
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x13, x13, x18
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x15, x15
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 11(x11)
fminm.s f15, f18, f15
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mul x14, x13, x18
fltq.d x17, f15, f15
csrrs x16, fflags, x0
c.lui x19, 0xfffeb
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, 339
li x13, 1 # SDModel boundary_value: integer boundary operand
srlw x20, x13, x19
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 6(x11)
li x12, 2415919059
fsd f16, 4(x12)
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x20, x14
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, dyn
csrrs x14, fflags, x0
fsub.d f19, f16, f18, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f16, f17, f20, f20, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.w x19, f15
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -6359905536296133798 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 7202851275520326640 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrci x14, dscratch0, 26
li x12, 2415919052
c.lw x15, 0(x12)
add x14, x16, x18
fsgnj.s f19, f14, f17
csrrs x19, fflags, x0
or x13, x19, x17
remw x18, x14, x18
fence.i
addi x19, x17, -1858
c.ebreak
c.srli x13, 17
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 15(x9)
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
fence.i
fcvt.lu.s x16, f16, dyn
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 1(x10)
fmsub.s f20, f14, f14, f13, rne
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
ori x16, x18, 254
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x12)
fence.tso
c.or x13, x15
fence iow, w
li x8, 2415919032
fsw f20, 15(x8)
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f14, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup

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