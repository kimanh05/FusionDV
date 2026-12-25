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
li x13, 0x1e4df56e5dbaf03a
li x14, 0x1e31539da4e66923
li x15, 0x9e98e4760058fc4
li x16, 0xfb9a9aa1c24b213c
li x17, 0xaca883400b39c956
li x18, 0xb05dd6871b94a27d
li x19, 0x9248e25f7792f6ef
li x20, 0xac63f2a898aaaee2
li x8, 0x53b8d1e97067d71
fmv.d.x f13, x8
li x8, 0xedb833bb05ec70ce
fmv.d.x f14, x8
li x8, 0xc5add6393111d08c
fmv.d.x f15, x8
li x8, 0x6339f8a9c9430b91
fmv.d.x f16, x8
li x8, 0x7b08a895360ce7aa
fmv.d.x f17, x8
li x8, 0xa150e3773f98dbc3
fmv.d.x f18, x8
li x8, 0x3c86026cc8a4e6aa
fmv.d.x f19, x8
li x8, 0x5df5bff4ccdf41f2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x994b6dd2e101d9d3
sd x10, 0(x9)
li x10, 0xf7bcf21540de5754
sd x10, 8(x9)
li x10, 0x5297ebc82c31d1bb
sd x10, 16(x9)
li x10, 0x9b04d80e2a9d01bf
sd x10, 24(x9)
li x10, 0xeff56510a7941c91
sd x10, 32(x9)
li x10, 0x50758e41356d682d
sd x10, 40(x9)
li x10, 0xae6781adcb4513da
sd x10, 48(x9)
li x10, 0x5c57c6e4b31f2846
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhu x15, x18, x15
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x14
divuw x17, x17, x20
sra x16, x17, x14
fcvt.wu.d x20, f15, rtz
csrrs x17, fflags, x0
mulhu x16, x20, x16
fence.i
fcvt.d.l f17, x15, dyn
csrrs x13, fflags, x0
sltu x17, x13, x15
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x18, x14
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x17, dyn
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -21
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 27
srliw x20, x14, 11
li x9, 2415919057
c.sd x13, 0(x9)
fmadd.s f16, f13, f19, f19, rmm
csrrs x16, fflags, x0
fminm.s f13, f19, f16
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x15, 3
c.slli x15, 8
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 10(x12)
c.and x14, x13
fence.i
fnmsub.s f19, f18, f20, f20, dyn
csrrs x15, fflags, x0
divuw x17, x19, x15
add x19, x15, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, dyn
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x18
divu x18, x15, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x20, x20, 195
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x14
c.subw x14, x15
fle.d x14, f18, f20
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x14, x15
divu x16, x18, x20
feq.d x19, f15, f17
csrrs x13, fflags, x0
fcvt.d.s f19, f19
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x15, rne
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sra x16, x19, x15
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 16(x11)
csrrs x14, fflags, x0
fence.i
fadd.d f19, f15, f16, dyn
csrrs x13, fflags, x0
fnmadd.d f19, f16, f18, f17, rne
csrrs x17, fflags, x0
fmadd.s f13, f17, f20, f16, rne
csrrs x14, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 5(x9)
csrrs x20, fflags, x0
fle.s x14, f18, f16
csrrs x19, fflags, x0
fltq.d x14, f19, f19
csrrs x17, fflags, x0
li x19, 0
csrrs x19, frm, x19
li x19, 7234880816403183022
csrrc x18, instret, x19
c.lui x17, 0x2
fdiv.s f18, f15, f13, dyn
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x18, x13
li x10, 2415919068
fsd f13, 15(x10)
csrrs x16, fflags, x0
c.li x13, -18
c.andi x14, -19
fence.i
div x19, x20, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x15, x15, 596
fcvtmod.w.d x16, f14, rtz
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fmin.d f20, f18, f16
csrrs x14, fflags, x0
fclass.s x19, f17
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addi x16, -8
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x19, x16, x18
fround.s f18, f19, dyn
csrrs x18, fflags, x0
li x10, 2415919054
lh x18, 0(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x19, -29
fcvt.lu.d x13, f14, dyn
csrrs x16, fflags, x0
feq.s x19, f15, f13
csrrs x13, fflags, x0
fence.i
fsub.d f19, f14, f14, rne
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, dyn
csrrs x16, fflags, x0
fcvt.w.s x18, f19, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919067
lwu x16, 1(x12)
fence.i
fsgnjn.s f13, f14, f14
csrrs x16, fflags, x0
fcvt.lu.d x17, f14, rup
csrrs x14, fflags, x0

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