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
li x13, 0xeba319e61bd551d4
li x14, 0x93ac7aadcf80e105
li x15, 0xc50381ddb8a7dc53
li x16, 0xf9a5769e5233ab25
li x17, 0x45c8738500f639b0
li x18, 0x9b92cca59eee70d1
li x19, 0xf0c8dddae9c8a150
li x20, 0xf6184ba62c9c2210
li x8, 0xdf973af14c97c6f7
fmv.d.x f13, x8
li x8, 0x50bfc7935585af35
fmv.d.x f14, x8
li x8, 0xef2a28225002cd9b
fmv.d.x f15, x8
li x8, 0x210e63977e1f70cc
fmv.d.x f16, x8
li x8, 0xa567ef4122eb59f0
fmv.d.x f17, x8
li x8, 0xf2caa9e42c79d734
fmv.d.x f18, x8
li x8, 0x1dc9907c77af8407
fmv.d.x f19, x8
li x8, 0xe712857b1fd0b66d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb0640a9b8b8e47e
sd x10, 0(x9)
li x10, 0xc8ad7b73a989c89d
sd x10, 8(x9)
li x10, 0xd403f6c994a5259f
sd x10, 16(x9)
li x10, 0xdd9de086c8ac22d
sd x10, 24(x9)
li x10, 0x577aee9a4ce4da84
sd x10, 32(x9)
li x10, 0xbf7981d0873b64d4
sd x10, 40(x9)
li x10, 0x710d79ed59aa6e1f
sd x10, 48(x9)
li x10, 0xda8abe69e595cee6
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
c.slli x13, 38
li x10, 2415919044
lw x16, 15(x10)
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x18, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f19, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
divuw x18, x13, x20
li x11, 2415919065
c.ld x13, 16(x11)
c.ebreak
csrrwi x16, dpc, 0
fnmsub.s f17, f18, f16, f16, rne
csrrs x17, fflags, x0
fdiv.s f19, f13, f13, dyn
csrrs x13, fflags, x0
fnmsub.d f19, f17, f19, f19, rdn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fcvt.d.wu f17, x19
csrrs x18, fflags, x0
fsgnjx.s f19, f15, f15
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x15, fflags, x0
fsqrt.s f19, f17, dyn
csrrs x16, fflags, x0
c.nop
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x15
csrrs x19, fflags, x0
li x12, 2415919053
fsw f15, 4(x12)
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.wu f20, x13
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 534530153108784427 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
srli x13, x16, 33
fmax.s f19, f20, f17
csrrs x19, fflags, x0
li x11, 2415919055
sh x19, 3(x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x13, x16
fence irw, iorw
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x19, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.add x14, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919066
c.sw x15, 12(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x17, x16, x15
c.mv x15, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
slliw x14, x14, 14
fence.i
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x13, x14, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f14, f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9075925625029157212 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8780943292313564850 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x18, f20, f20
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x14, 27
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, dyn
csrrs x16, fflags, x0
li x11, 2415919042
lw x20, 15(x11)
c.slli x20, 5
fleq.s x14, f14, f13
csrrs x16, fflags, x0
remu x13, x15, x16
and x15, x19, x16
li x8, 2415919069
c.sd x14, 8(x8)
c.ebreak
mul x17, x20, x15
fence.i
li x11, 2415919064
lw x16, 6(x11)
fli.d f19, 16.0
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
froundnx.s f14, f19, dyn
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x16, dyn
csrrs x16, fflags, x0
sraw x18, x16, x17
fence.i
fminm.s f15, f13, f17
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x12)
fence.i
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 7(x12)
csrrs x18, fflags, x0
sraiw x16, x14, 6
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x20, x20, x19
li x17, -1393650612280052739
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrw x19, dscratch1, x17
c.add x13, x17
sllw x17, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x17, x17
lui x13, 864256
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f19, 0x1.0p-7
csrrs x16, fflags, x0
mul x19, x18, x15
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x14, x15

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