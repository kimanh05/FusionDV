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
li x13, 0xe64130b2937047f2
li x14, 0x1c92f330cc90e6d1
li x15, 0xed0670152c363e52
li x16, 0x5569f66029c8eed
li x17, 0xd493f486e352af
li x18, 0xc3f3b67f9dd45a88
li x19, 0xc39a6f32c6189159
li x20, 0x9ac97ffa1c72f35d
li x8, 0x7f41050bb45fcd2b
fmv.d.x f13, x8
li x8, 0xdcad987dba4af869
fmv.d.x f14, x8
li x8, 0x385c97b1cc129baf
fmv.d.x f15, x8
li x8, 0xccd51520539e5b48
fmv.d.x f16, x8
li x8, 0x4476e9347e0617e3
fmv.d.x f17, x8
li x8, 0xe99bf616463f7866
fmv.d.x f18, x8
li x8, 0x97c15bcb759dd25b
fmv.d.x f19, x8
li x8, 0x41260d19ec1073cf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5bf2ea3738416426
sd x10, 0(x9)
li x10, 0x10760f13752c19ea
sd x10, 8(x9)
li x10, 0x61019edcc18f72ca
sd x10, 16(x9)
li x10, 0x86c0298a75fba545
sd x10, 24(x9)
li x10, 0x8aac3dec40faf423
sd x10, 32(x9)
li x10, 0x7b7b634cd11ff3be
sd x10, 40(x9)
li x10, 0x92e5385b8c130f2
sd x10, 48(x9)
li x10, 0x4986597f5166b6a8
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
xor x17, x17, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x13, 942080
li x8, 2415919051
fsw f14, 11(x8)
csrrs x16, fflags, x0
remw x20, x15, x14
fence.i
li x9, 2415919062
c.ld x15, 0(x9)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x15, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
srlw x13, x13, x19
fcvt.d.wu f13, x20
csrrs x20, fflags, x0
fcvt.s.w f20, x15, rup
csrrs x13, fflags, x0
fmaxm.d f16, f20, f17
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -6055974935337329690 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -6876973739458167915 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
srai x15, x13, 1
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addi x15, 28
fmaxm.s f13, f13, f15
csrrs x18, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x17, x19
sra x13, x18, x20
csrrsi x13, time, 19
c.addiw x18, 11
fle.d x15, f20, f15
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x14, x17
fcvt.w.d x14, f19, rup
csrrs x13, fflags, x0
fcvt.l.s x19, f19, dyn
csrrs x14, fflags, x0
fsgnj.d f15, f17, f17
csrrs x13, fflags, x0
fence.i
fmin.d f20, f20, f20
csrrs x18, fflags, x0
sraw x13, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 43
fcvt.d.w f18, x20
csrrs x18, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x13
fsqrt.d f19, f17, dyn
csrrs x18, fflags, x0
li x19, 6066829760237198512
csrrw x19, dscratch0, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x18, -5
li x8, 2415919062
ld x20, 3(x8)
li x8, 2415919054
c.ld x14, 0(x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x16, x20
lui x15, 839680
addw x16, x17, x17
c.nop
li x17, 0 # SDModel boundary_value: integer boundary operand
srli x20, x17, 46
fcvt.s.lu f15, x17, rdn
csrrs x15, fflags, x0
fmv.d.x f15, x14
csrrs x20, fflags, x0
fli.s f19, -1.0
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x13
csrrs x20, fflags, x0
fmv.d.x f19, x20
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, 6
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x14, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
srl x16, x13, x16
fminm.d f20, f13, f20
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
sub x20, x15, x13
c.addi16sp sp, 16
fnmsub.s f19, f15, f19, f20, rmm
csrrs x15, fflags, x0
c.lui x18, 0xffff2
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
c.li x17, 3
fli.d f18, 128.0
csrrs x17, fflags, x0
remw x20, x13, x18
fmaxm.s f18, f17, f15
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.wu f15, x20, dyn
csrrs x17, fflags, x0
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, rdn
csrrs x18, fflags, x0
fence.i
fmsub.s f18, f15, f15, f19, dyn
csrrs x13, fflags, x0
fcvt.d.l f13, x13, rtz
csrrs x18, fflags, x0
fence.i
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 0(sp)
c.addi x20, 26
fence.i
li x18, 24
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x19, fflags, x18
mulhu x13, x19, x17
remw x14, x17, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x14, x14
fminm.s f17, f15, f15
csrrs x13, fflags, x0
lui x14, 135168
mulh x17, x17, x14
mul x19, x15, x15
fence.i
slti x13, x14, -1151
fmin.s f15, f20, f13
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