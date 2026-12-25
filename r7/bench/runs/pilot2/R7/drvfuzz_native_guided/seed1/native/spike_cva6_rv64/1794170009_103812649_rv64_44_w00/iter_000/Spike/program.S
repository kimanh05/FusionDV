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
li x13, 0x33942af18e7e53f1
li x14, 0x47cb137ea9737b20
li x15, 0xcf43e5857d672554
li x16, 0xbc0402d2fa62c2c5
li x17, 0x8f09324e715ec1c5
li x18, 0xbb3d41fb5ab7ca88
li x19, 0xeae13198ed7831c3
li x20, 0x196e662843071f37
li x8, 0x7be916854cdb07b7
fmv.d.x f13, x8
li x8, 0x53daf7bd125d414c
fmv.d.x f14, x8
li x8, 0xd9a45279de89c5c
fmv.d.x f15, x8
li x8, 0x379156d1cc410551
fmv.d.x f16, x8
li x8, 0xa1c4e136b07a898a
fmv.d.x f17, x8
li x8, 0x5b2345d42b78787a
fmv.d.x f18, x8
li x8, 0x50728c7a966f3402
fmv.d.x f19, x8
li x8, 0xb23a34a47818bb25
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2cc98b7debb09c17
sd x10, 0(x9)
li x10, 0x21e08b96edc2473d
sd x10, 8(x9)
li x10, 0x2466a2289bd3363d
sd x10, 16(x9)
li x10, 0x7b95540ba5a78155
sd x10, 24(x9)
li x10, 0xcae3da8530990cf1
sd x10, 32(x9)
li x10, 0x2b7f82ed9c2c2d99
sd x10, 40(x9)
li x10, 0x38b35a412ebc45da
sd x10, 48(x9)
li x10, 0xc763fc9f42e23ff4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.d f18, f19, f20, rtz
csrrs x16, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 9(x8)
fltq.s x19, f17, f14
csrrs x19, fflags, x0
fnmsub.s f18, f13, f15, f15, rup
csrrs x19, fflags, x0
remw x17, x17, x16
fence.i
subw x18, x16, x16
fcvt.d.s f16, f18
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.xor x14, x14
fmax.d f19, f13, f13
csrrs x16, fflags, x0
addiw x18, x17, 2021
fminm.s f19, f18, f19
csrrs x15, fflags, x0
li x12, 2415919054
c.sd x15, 8(x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x8)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f14, f19, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.s x19, f19, f19
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x19, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f17, f18, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.d f16, f17, f15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x15, x15, x13
c.addi x20, 8
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 62
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 28
fcvt.w.s x17, f17, rdn
csrrs x15, fflags, x0
li x2, 2415919035
c.lwsp x18, 0(sp)
slti x20, x17, -1070
fmadd.d f16, f18, f18, f17, rup
csrrs x14, fflags, x0
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
fdiv.s f20, f19, f18, dyn
csrrs x17, fflags, x0
fcvt.s.l f19, x20, rup
csrrs x19, fflags, x0
fmul.s f14, f20, f20, rne
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1828728213 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 805422152 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fleq.s x15, f13, f19
csrrs x17, fflags, x0
li x16, 1
csrrc x13, frm, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 12
fleq.d x13, f16, f20
csrrs x20, fflags, x0
addw x13, x17, x20
fence.i
c.xor x13, x14
fnmadd.d f15, f18, f16, f20, rne
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.s f16, f15, f15, rmm
csrrs x13, fflags, x0
fence.i
fsub.d f13, f14, f14, rup
csrrs x17, fflags, x0
slliw x15, x19, 26
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 10(x9)
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x15
fsgnjx.s f14, f16, f16
csrrs x16, fflags, x0
fclass.s x18, f19
csrrs x20, fflags, x0
fence.i
fclass.s x15, f16
csrrs x15, fflags, x0
li x2, 2415919047
c.lwsp x17, 16(sp)
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addiw x15, -23
addi x13, x19, 366
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x14, dyn
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
fltq.d x14, f17, f19
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x14
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
remu x13, x17, x14
sllw x18, x19, x19
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x18, x20
div x20, x16, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x18, rtz
csrrs x17, fflags, x0
remu x18, x13, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fleq.d x17, f17, f20
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x15, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x16, x19, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 4
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srl x14, x15, x16
fence.i
remw x17, x17, x13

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