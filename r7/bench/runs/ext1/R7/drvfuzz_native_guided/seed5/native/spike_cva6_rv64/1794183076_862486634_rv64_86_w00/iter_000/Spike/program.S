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
li x13, 0x1cd186d33845199c
li x14, 0xcbedf5c95ecc343d
li x15, 0xbac9293ac8d6d9ec
li x16, 0xed987b4c05bd33b0
li x17, 0xb4ab8b4d03830c83
li x18, 0x67e4bebcd1d989e6
li x19, 0x2b9249d01accc2d0
li x20, 0x8de53256498283c3
li x8, 0x294287863cdc1f33
fmv.d.x f13, x8
li x8, 0x5079a1b24ab531fd
fmv.d.x f14, x8
li x8, 0x7c3c9ed7aef47bb9
fmv.d.x f15, x8
li x8, 0x85d904511e290a
fmv.d.x f16, x8
li x8, 0xa156ac6e91e92f79
fmv.d.x f17, x8
li x8, 0xf6d147649865ab36
fmv.d.x f18, x8
li x8, 0xa4e1d89387bf54bb
fmv.d.x f19, x8
li x8, 0xf46d68941f97105f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc8fed8609f536655
sd x10, 0(x9)
li x10, 0x434aa34833495a00
sd x10, 8(x9)
li x10, 0xbbe07e9837511cc0
sd x10, 16(x9)
li x10, 0xa5ddc088c3c96a19
sd x10, 24(x9)
li x10, 0x440e777ef35b97c3
sd x10, 32(x9)
li x10, 0xc26fef3bfb523a27
sd x10, 40(x9)
li x10, 0x1645ba10dc8e8ace
sd x10, 48(x9)
li x10, 0x45ecbbbce5f153fa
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x20, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x18, x20, -116
li x17, 1090596692
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrs x18, dcsr, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x12, 2415919054
lbu x19, 1(x12)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
li x8, 2415919065
c.sd x15, 16(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltu x13, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f18, f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f14, f18, f14, rmm
csrrs x18, fflags, x0
li x9, 2415919066
lw x16, 10(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x16, 167936
fle.s x15, f16, f16
csrrs x16, fflags, x0
c.ebreak
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x20, x15, x16
fence.i
mulhu x20, x19, x17
fence.i
fminm.s f19, f15, f16
csrrs x17, fflags, x0
fadd.d f13, f14, f16, rmm
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x16, x19
c.srai x14, 40
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919044
c.ld x13, 8(x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x19
mulw x20, x18, x17
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 3(x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x14
fle.s x18, f20, f20
csrrs x16, fflags, x0
li x2, 2415919059
c.lwsp x19, 12(sp)
li x16, -878063530891405523
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x13, dscratch1, x16
fli.d f18, 256.0
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 0(sp)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f13, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 45
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x15, fcsr, x14
fcvt.wu.s x19, f19, rtz
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.s f14, f20, f15, rdn
csrrs x17, fflags, x0
fmin.d f20, f19, f14
csrrs x18, fflags, x0
fleq.d x17, f15, f13
csrrs x18, fflags, x0
fltq.s x19, f18, f20
csrrs x19, fflags, x0
li x9, 2415919070
c.lw x14, 4(x9)
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x19, 1852
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.s f18, f14, f13
csrrs x20, fflags, x0
mulhsu x19, x15, x19
fli.s f19, -1.0
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x18
csrrs x16, fflags, x0
fmin.s f19, f15, f15
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f13, f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2632695369 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fclass.s x17, f13
csrrs x15, fflags, x0
andi x19, x15, -660
fence.i
li x12, 2415919055
c.ld x14, 8(x12)
divu x17, x19, x17
fsub.s f13, f20, f17, rmm
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x14, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x18, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x10, 2415919061
c.sd x15, 16(x10)
remu x17, x13, x14
fence.i
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 15(x9)
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, 360
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 0
c.or x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 8(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x16, x16, 36
mulhsu x16, x17, x13
li x8, 2415919033
sd x17, 2(x8)
c.or x14, x14
fence.i
fcvt.d.wu f14, x20
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f17, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032
lb x16, 14(x10)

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