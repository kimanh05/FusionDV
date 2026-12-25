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
li x13, 0x5936dc03cc7b7a6b
li x14, 0xe49594a8d9967102
li x15, 0x319090afedf26ea5
li x16, 0xe19996ababb1a301
li x17, 0x5e5bf850868f8c5a
li x18, 0x2f87dc6be303d14c
li x19, 0x46a9d72731d4623a
li x20, 0x4e42b02c9885d160
li x8, 0xa2c00d1376afc275
fmv.d.x f13, x8
li x8, 0x570d2447d44615eb
fmv.d.x f14, x8
li x8, 0x723541f72598cb66
fmv.d.x f15, x8
li x8, 0xe7c555d7f4c83cbc
fmv.d.x f16, x8
li x8, 0xa3697e4e4415e1f9
fmv.d.x f17, x8
li x8, 0x4b76cfbd5fd26efb
fmv.d.x f18, x8
li x8, 0x4d9a6bf4398ba755
fmv.d.x f19, x8
li x8, 0x791325742b95d3dc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xaa693c2ada15bd86
sd x10, 0(x9)
li x10, 0x3a1400371b1f835a
sd x10, 8(x9)
li x10, 0xccc6abbdbf34f747
sd x10, 16(x9)
li x10, 0x71a27a5b813a0f2
sd x10, 24(x9)
li x10, 0x353971d89954d98
sd x10, 32(x9)
li x10, 0xb1f2fa1b355e3e81
sd x10, 40(x9)
li x10, 0xd4a04e6e01794af9
sd x10, 48(x9)
li x10, 0x825a2272d53ec933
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
fence.i
fltq.s x20, f18, f18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.d f15, f20, f13, f15, rdn
csrrs x18, fflags, x0
c.nop
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x19, x17
fleq.s x17, f18, f16
csrrs x17, fflags, x0
fcvt.lu.d x14, f20, dyn
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 26
fcvt.l.s x19, f17, dyn
csrrs x17, fflags, x0
fence.i
fence.i
flt.d x17, f19, f15
csrrs x13, fflags, x0
fence.i
c.ebreak
csrrwi x20, dpc, 23
fence.i
addiw x17, x20, -230
fcvt.d.w f14, x19
csrrs x14, fflags, x0
feq.s x15, f17, f14
csrrs x13, fflags, x0
c.nop
mulhsu x17, x15, x20
fcvt.w.d x20, f15, rne
csrrs x20, fflags, x0
fmax.s f17, f19, f20
csrrs x14, fflags, x0
fleq.s x18, f20, f19
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sltiu x18, x13, -1
andi x13, x13, -1931
c.slli x13, 37
fsub.d f17, f19, f19, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 1
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fence.i
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f14, f18, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x17, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mul x18, x13, x20
sll x17, x20, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x19, x15, 46
fcvt.wu.s x16, f16, rdn
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x13, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x18
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x15, dyn
csrrs x15, fflags, x0
mul x19, x17, x18
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 0(x11)
fminm.d f14, f18, f20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f18, f20, f17
csrrs x18, fflags, x0
fminm.d f19, f17, f16
csrrs x20, fflags, x0
csrrci x20, mcause, 18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x19
csrrs x19, fflags, x0
li x12, 2415919051
ld x19, 11(x12)
fminm.s f16, f18, f18
csrrs x17, fflags, x0
fsgnjx.s f17, f18, f16
csrrs x13, fflags, x0
fleq.s x20, f14, f14
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f19, rne
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
rem x19, x18, x19
fence.i
mulhsu x18, x19, x18
remuw x18, x18, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x14, rdn
csrrs x14, fflags, x0
li x8, 2415919057
ld x16, 3(x8)
mulh x14, x18, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
sub x18, x16, x17
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 1(x10)
csrrs x14, fflags, x0
c.andi x14, -32
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x17, 14
fadd.d f17, f18, f16, dyn
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x12)
fleq.s x20, f15, f14
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 60
fcvt.w.d x19, f18, rtz
csrrs x17, fflags, x0
fnmsub.d f17, f17, f15, f14, rne
csrrs x15, fflags, x0
li x11, 2415919054
sd x13, 6(x11)
c.lui x20, 0xfffe2
fsub.d f20, f20, f13, rup
csrrs x15, fflags, x0
c.ebreak
andi x20, x16, 976
li x19, 0 # SDModel exception_trigger: divide-by-zero operand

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