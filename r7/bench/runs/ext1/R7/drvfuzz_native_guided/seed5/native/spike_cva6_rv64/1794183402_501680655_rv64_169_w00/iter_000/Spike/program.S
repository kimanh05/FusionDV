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
li x13, 0x8df46415f6ebecb9
li x14, 0x592aa29677283190
li x15, 0x61c40f22d6b86b67
li x16, 0x695f8d89fe2eaa75
li x17, 0xa64f0116c9eba38a
li x18, 0xe0e2cbf32471fb0e
li x19, 0x2893a5c5095c2d43
li x20, 0x5b0592b6155d3368
li x8, 0x83b32014467bd84f
fmv.d.x f13, x8
li x8, 0xed6aeb290fd65a9e
fmv.d.x f14, x8
li x8, 0x68e03a51d19e2cf7
fmv.d.x f15, x8
li x8, 0x89db84833b2575cb
fmv.d.x f16, x8
li x8, 0x95efbc3c10c9a8d1
fmv.d.x f17, x8
li x8, 0xc2bf4784e2349b88
fmv.d.x f18, x8
li x8, 0xe5741e0a0702a3b
fmv.d.x f19, x8
li x8, 0x84128a0f9a178f61
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3edc585c0c6dec42
sd x10, 0(x9)
li x10, 0x82a9be6ccb197e6d
sd x10, 8(x9)
li x10, 0x9d944d663f1eb405
sd x10, 16(x9)
li x10, 0xcfb0b23c233b08fd
sd x10, 24(x9)
li x10, 0xfb24edb3527e58f1
sd x10, 32(x9)
li x10, 0xd54cacb58bec905e
sd x10, 40(x9)
li x10, 0x894c2ec0b8f0adf0
sd x10, 48(x9)
li x10, 0xe642b8b8b048e522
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
fence ir, i
fence.i
fence.i
fadd.s f20, f17, f17, rne
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -3014080181693881666 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 7766286157397004394 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.andi x15, -29
fli.s f14, 16.0
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f15, f18, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srli x13, 38
fcvtmod.w.d x16, f20, rtz
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srl x18, x14, x15
fmv.d.x f18, x19
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x14, f20, f13
csrrs x20, fflags, x0
divu x20, x16, x16
fcvt.lu.s x18, f19, rtz
csrrs x19, fflags, x0
c.li x13, 0
csrrsi x20, mtval, 23
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x18
csrrs x16, fflags, x0
mulhu x14, x15, x18
c.li x13, -31
remuw x19, x20, x20
fdiv.d f18, f17, f14, dyn
csrrs x16, fflags, x0
fmsub.s f14, f20, f15, f17, rne
csrrs x15, fflags, x0
li x10, 2415919043
c.sw x14, 12(x10)
fsqrt.d f17, f17, rdn
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.s f13, f14, f18, rne
csrrs x16, fflags, x0
mulhsu x20, x13, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x14, x14
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 12(x9)
csrrs x20, fflags, x0
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fleq.s x17, f16, f14
csrrs x15, fflags, x0
fminm.d f14, f16, f19
csrrs x16, fflags, x0
fnmsub.s f16, f19, f16, f19, rtz
csrrs x17, fflags, x0
c.addiw x18, -23
c.addi x18, 28
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fcvt.wu.d x15, f20, rdn
csrrs x13, fflags, x0
li x13, 8798879486972070338
csrrc x16, cycle, x13
fadd.s f17, f13, f19, rmm
csrrs x16, fflags, x0
fleq.s x13, f16, f16
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 47
fence.i
mul x20, x13, x19
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x17
c.lui x13, 0x4
fmul.d f16, f18, f16, dyn
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x14, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
subw x18, x18, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x16, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x17, 30
fsgnj.s f16, f15, f20
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x14, x14
fence.i
li x19, 90
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x19, fcsr, x19
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x14, x18
srli x16, x20, 41
fnmsub.s f13, f14, f14, f17, rup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 11
li x2, 2415919063
c.ldsp x15, 16(sp)
fltq.s x16, f15, f15
csrrs x18, fflags, x0
fcvt.wu.s x18, f18, dyn
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x17
fence.i
mulhsu x18, x13, x15
fence.i
fli.s f15, 1.25
csrrs x17, fflags, x0
li x17, -157897657082658030
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x14, time, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, rup
csrrs x14, fflags, x0
li x10, 2415919063
lbu x16, 10(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x14
csrrs x19, fflags, x0
fround.d f15, f16, rup
csrrs x18, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 14(x8)
srai x18, x20, 27
feq.s x18, f15, f13
csrrs x16, fflags, x0
fsgnjx.s f15, f13, f16
csrrs x15, fflags, x0
rem x18, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x16, x15, 52
and x14, x20, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand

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