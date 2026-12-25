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
li x13, 0x13bbe8a0df43582a
li x14, 0x37212bc86e09ed8f
li x15, 0x9e1fc65fe79c7106
li x16, 0xac5261cd4f42e7ba
li x17, 0xb854451108f631cc
li x18, 0x493da89d74306f99
li x19, 0xb6993de6788e4873
li x20, 0x5f67ae8c8b44a2ac
li x8, 0x22e5702f4177e460
fmv.d.x f13, x8
li x8, 0x3d9fce4cdf8d83bf
fmv.d.x f14, x8
li x8, 0xcfd342f3c624e160
fmv.d.x f15, x8
li x8, 0xe7a9ede171da93ef
fmv.d.x f16, x8
li x8, 0xdb0d850b050f2475
fmv.d.x f17, x8
li x8, 0x94e8debaff089ddc
fmv.d.x f18, x8
li x8, 0x9871fa9e0bccaf54
fmv.d.x f19, x8
li x8, 0xbe8b9b6432c9c46
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3a397ded8d4e2ecf
sd x10, 0(x9)
li x10, 0xb3e06fbc6fd9baec
sd x10, 8(x9)
li x10, 0xc6c177cb7ed45041
sd x10, 16(x9)
li x10, 0x7d5326f54304f52a
sd x10, 24(x9)
li x10, 0x880ddb4389fbef3b
sd x10, 32(x9)
li x10, 0x26342e5b88340d39
sd x10, 40(x9)
li x10, 0xf00bc33d5a35c730
sd x10, 48(x9)
li x10, 0x28ac455010ab3907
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
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f16, f15, f15, f16, dyn
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 5
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, -22
fnmsub.d f14, f18, f18, f20, rmm
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 5(x10)
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x15, x14, x16
fence.i
div x20, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f15, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x13
csrrs x14, fflags, x0
fcvtmod.w.d x13, f18, rtz
csrrs x13, fflags, x0
sltu x13, x15, x14
addi x17, x15, 1
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
fli.d f14, 0.3125
csrrs x15, fflags, x0
c.lui x16, 0x15
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x19, x13
c.li x14, 26
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 23
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x17, x15
sllw x20, x16, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
sltu x19, x17, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x20, dyn
csrrs x15, fflags, x0
fsgnj.d f13, f20, f16
csrrs x13, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 2(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919034
c.ldsp x15, 8(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x16, fflags, x0
divw x16, x15, x13
fclass.d x17, f18
csrrs x20, fflags, x0
slliw x13, x15, 0
fltq.s x14, f16, f14
csrrs x20, fflags, x0
fence.i
fminm.s f16, f18, f16
csrrs x16, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 2(x10)
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x16
divuw x19, x18, x18
li x8, 2415919049
c.sw x13, 0(x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x18, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x17, dyn
csrrs x20, fflags, x0
fmin.d f13, f16, f18
csrrs x16, fflags, x0
fcvt.s.w f17, x20, rtz
csrrs x16, fflags, x0
divuw x18, x15, x13
c.mv x20, x17
fence.i
li x11, 2415919072
lb x18, 5(x11)
fmaxm.s f14, f19, f15
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x18, x14, x17
addiw x19, x13, 944
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x13, x18, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
sraiw x17, x16, 17
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x15, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x16
fminm.d f17, f18, f18
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f20, f14, f15
csrrs x19, fflags, x0
fsqrt.s f13, f14, rmm
csrrs x17, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 5(x9)
fleq.s x15, f15, f18
csrrs x20, fflags, x0
fence.i
fmadd.d f19, f16, f13, f13, rup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x16, x18, -1897
fcvt.s.lu f17, x17, rne
csrrs x17, fflags, x0
fclass.d x19, f20
csrrs x14, fflags, x0
li x11, 2415919036
c.ld x15, 8(x11)
fround.s f17, f13, dyn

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