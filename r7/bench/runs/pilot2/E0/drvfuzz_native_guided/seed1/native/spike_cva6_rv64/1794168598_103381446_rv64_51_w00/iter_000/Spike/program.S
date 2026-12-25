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
li x13, 0xfc7b57293300a95b
li x14, 0xa8502be4f695def7
li x15, 0x5313ccdb7f138bad
li x16, 0x260098b3db4db17
li x17, 0x6d808c2ccdadaba4
li x18, 0xe77da65b2b86a0a3
li x19, 0xa5297ca9f9964723
li x20, 0x134c889a4b9ea9b8
li x8, 0x9128813187190c99
fmv.d.x f13, x8
li x8, 0x67708ee4d612b561
fmv.d.x f14, x8
li x8, 0xd289a9a9290eaec8
fmv.d.x f15, x8
li x8, 0x4dd2abccbfb475fe
fmv.d.x f16, x8
li x8, 0xcfa7f5bfc1d01c99
fmv.d.x f17, x8
li x8, 0x8b8b6bb0789c8240
fmv.d.x f18, x8
li x8, 0xb0cb93534869c64e
fmv.d.x f19, x8
li x8, 0x738d5e09979d50f6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x47ad3a51baeec871
sd x10, 0(x9)
li x10, 0x717574b676094f53
sd x10, 8(x9)
li x10, 0x5a8bdf5447ca6c4d
sd x10, 16(x9)
li x10, 0xbac7955eb90625be
sd x10, 24(x9)
li x10, 0x434122b63f8bbcf6
sd x10, 32(x9)
li x10, 0x6010345d671671dd
sd x10, 40(x9)
li x10, 0x2a31b35c69c5a962
sd x10, 48(x9)
li x10, 0x1749cb034e417adc
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
c.lui x15, 0x18
li x10, 2415919064
sb x14, 6(x10)
srli x15, x13, 51
divu x13, x19, x18
remw x17, x13, x14
c.andi x13, -12
fnmadd.s f16, f17, f18, f18, rmm
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x18, x19, x14
fcvt.s.lu f16, x19, dyn
csrrs x17, fflags, x0
fcvt.d.lu f14, x17, rdn
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x18, x14, 10
fsgnjx.d f17, f14, f19
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fdiv.s f18, f20, f20, rdn
csrrs x13, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 272479361 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3248685436 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f15, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
fmv.d.x f15, x18
csrrs x13, fflags, x0
c.nop
fence.i
remu x18, x20, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
slliw x17, x16, 30
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
addiw x14, x15, 928
fleq.d x18, f16, f14
csrrs x15, fflags, x0
c.or x15, x15
fcvt.s.w f19, x19, rmm
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x19, x17
xor x15, x14, x20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x15, x20
sll x15, x13, x15
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 16(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x19
fround.d f17, f17, dyn
csrrs x18, fflags, x0
fsgnjn.s f13, f14, f17
csrrs x15, fflags, x0
slliw x15, x19, 27
fcvt.s.wu f14, x17, rmm
csrrs x14, fflags, x0
c.slli x15, 1
fround.d f19, f17, dyn
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x19, x18, 13
c.sub x14, x15
li x14, 3
csrrc x18, fcsr, x14
sll x13, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f20, f20, f19
csrrs x20, fflags, x0
li x8, 2415919068
c.ld x14, 0(x8)
fence.i
divw x16, x13, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 18627763 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 145415925 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.l f17, x20, rne
csrrs x19, fflags, x0
remu x14, x20, x17
c.addw x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slli x20, x20, 21
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -2470887945673567647 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -6358728313117568382 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.d f20, f18, f14, rmm
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x15, x18, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x18, x15, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x13, x16, -253
fle.s x16, f17, f17
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x16
fmin.s f17, f18, f14
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ori x13, x16, -1074
fsub.s f15, f20, f17, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3610130892396586680 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3094254455055962165 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.s f20, f20, f14
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x17, x15, 9
fli.s f15, 65536.0
csrrs x13, fflags, x0
fcvt.d.wu f13, x20
csrrs x14, fflags, x0
mulh x19, x13, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 16(sp)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fmadd.d f16, f17, f14, f14, rdn
csrrs x20, fflags, x0
fsgnjn.d f17, f16, f14
csrrs x18, fflags, x0
div x16, x17, x15
li x11, 2415919060
lwu x20, 9(x11)
fence.i
fence.i
and x17, x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x12)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.d.wu f17, x19
csrrs x20, fflags, x0
fmax.s f16, f20, f13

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