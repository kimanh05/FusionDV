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
li x13, 0x3e47339df8d63749
li x14, 0xc2ee1555a57e4ffd
li x15, 0xb4adc94d66d602f2
li x16, 0xc78a4fb0601aaa67
li x17, 0xa485a8d37c973baa
li x18, 0xfa4c4098fcd47d85
li x19, 0xc732f1ef15f9e48b
li x20, 0xbb2f05e0122cedfd
li x8, 0x74898b55bb59ab5d
fmv.d.x f13, x8
li x8, 0xb4eb1c8778af9028
fmv.d.x f14, x8
li x8, 0x12b239fda75dc9dc
fmv.d.x f15, x8
li x8, 0x19e56b0cbe11455b
fmv.d.x f16, x8
li x8, 0x2cfef6bc75a9292e
fmv.d.x f17, x8
li x8, 0x9840c698fba73c58
fmv.d.x f18, x8
li x8, 0xece51497d961fe6a
fmv.d.x f19, x8
li x8, 0xe525f5bc12dc2f22
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x328084ef311f9edf
sd x10, 0(x9)
li x10, 0xce8390b81de3d115
sd x10, 8(x9)
li x10, 0x2ad535b177ec03b
sd x10, 16(x9)
li x10, 0x4a2407b4ef4786e1
sd x10, 24(x9)
li x10, 0x260173f7a18dab8d
sd x10, 32(x9)
li x10, 0x8e93201ce21eecfd
sd x10, 40(x9)
li x10, 0xe4ee69629387724b
sd x10, 48(x9)
li x10, 0xf4dd2bddfee1eeee
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x10, 2415919036
c.sd x15, 16(x10)
fmv.x.w x20, f14
csrrs x15, fflags, x0
fli.d f14, 0x1.0p-4
csrrs x14, fflags, x0
li x2, 2415919061
c.swsp x13, 8(sp)
fli.s f14, 0.375
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
sllw x19, x19, x16
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 9(x11)
li x18, 10
csrrc x14, fflags, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fcvt.w.d x18, f19, rtz
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, -8
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x19, x16, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x14, x14
divu x19, x13, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
add x20, x14, x15
fence.i
fnmsub.s f13, f13, f16, f15, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x15, x15, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fli.s f18, 8.0
csrrs x20, fflags, x0
divu x17, x16, x18
fence.i
li x10, 2415919070
lhu x18, 4(x10)
divw x15, x13, x14
fli.d f14, 1.25
csrrs x13, fflags, x0
fmv.x.d x18, f14
csrrs x17, fflags, x0
fence.i
li x18, -8947041465736460625
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x14, cycle, x18
fltq.d x16, f20, f17
csrrs x16, fflags, x0
sltu x20, x16, x17
fence.i
rem x17, x14, x18
fence.i
fli.s f14, 8.0
csrrs x18, fflags, x0
fli.d f17, 0.25
csrrs x16, fflags, x0
divw x14, x19, x15
fleq.d x15, f14, f13
csrrs x17, fflags, x0
fence.i
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 5(x12)
csrrs x18, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 13(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 8(x8)
csrrs x20, fflags, x0
slti x13, x20, 1809
sraw x15, x19, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x13, x17, 1058
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f15, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
andi x19, x20, 1625
c.or x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fmadd.d f16, f15, f17, f13, dyn
csrrs x13, fflags, x0
li x8, 2415919034
ld x14, 16(x8)
c.srli x15, 35
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 11(x9)
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4016289349 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 312461293 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvtmod.w.d x17, f20, rtz
csrrs x17, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x18, x18
c.xor x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f17, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.wu f20, x13, rne
csrrs x20, fflags, x0
li x9, 2415919059
fsd f19, 14(x9)
csrrs x14, fflags, x0
fcvt.d.w f20, x13
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
slti x13, x20, -1809
fmul.s f18, f16, f16, rmm
csrrs x16, fflags, x0
fcvt.d.l f14, x15, dyn
csrrs x15, fflags, x0
lui x19, 356352
li x13, 4864760564489733147
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrs x18, mtval2, x13
fcvt.d.w f16, x20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.w x14, f13
csrrs x15, fflags, x0
fence.i
fence.i
fcvt.d.w f20, x14
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x14, x20
fli.d f16, 0.4375
csrrs x15, fflags, x0
mulh x20, x19, x14
fltq.s x19, f20, f16
csrrs x13, fflags, x0
div x15, x20, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup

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