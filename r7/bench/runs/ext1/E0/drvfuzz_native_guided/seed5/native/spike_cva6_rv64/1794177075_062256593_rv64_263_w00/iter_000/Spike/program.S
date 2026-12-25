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
li x13, 0x7ca18f8b247faffe
li x14, 0x7dfa2776be7c90e9
li x15, 0x9c4c45985506d36d
li x16, 0x9130922c22117bae
li x17, 0x762120d454420081
li x18, 0x434150c955d66d15
li x19, 0x9d37965105274116
li x20, 0xad57378148f0ec23
li x8, 0xd127015d3bf764b7
fmv.d.x f13, x8
li x8, 0xff4a6f4395663400
fmv.d.x f14, x8
li x8, 0x2a4c81e1eab51552
fmv.d.x f15, x8
li x8, 0xedabfde357604d33
fmv.d.x f16, x8
li x8, 0x89da87ec2059f492
fmv.d.x f17, x8
li x8, 0x73fc58058ccae98c
fmv.d.x f18, x8
li x8, 0xeca205d122dc5a18
fmv.d.x f19, x8
li x8, 0xffc4021a72bae20c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xda5be9073e966149
sd x10, 0(x9)
li x10, 0xa9efaa67a2b39ae7
sd x10, 8(x9)
li x10, 0x630a5d8a08772205
sd x10, 16(x9)
li x10, 0x8dce7faecbf65939
sd x10, 24(x9)
li x10, 0x790cf56f2633b4f2
sd x10, 32(x9)
li x10, 0xacde659b9ae950e
sd x10, 40(x9)
li x10, 0x75e29ccbcb329668
sd x10, 48(x9)
li x10, 0xe915f82bd038a8e2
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
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f16, 0x1.0p-7
csrrs x17, fflags, x0
c.srai x13, 58
li x10, 2415919070
c.sw x14, 16(x10)
li x12, 2415919041
lbu x15, 3(x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x17, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x14
c.nop
fcvt.wu.s x15, f14, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.lu.s x15, f17, rne
csrrs x13, fflags, x0
fmsub.s f15, f18, f16, f19, rup
csrrs x16, fflags, x0
sllw x15, x20, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1674272950 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2244815991 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.s f20, f19, f13
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
c.and x15, x13
li x19, 51
csrrc x14, fcsr, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x20, x19, 18
fminm.d f15, f19, f17
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x16, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x15, x15, x13
fdiv.s f19, f15, f17, rup
csrrs x15, fflags, x0
c.addi x17, 23
fcvt.lu.d x19, f18, rup
csrrs x17, fflags, x0
fltq.s x19, f19, f13
csrrs x19, fflags, x0
fence.i
fence.i
fcvt.s.d f18, f17, dyn
csrrs x16, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x20, x15, x20
sub x17, x16, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
csrrsi x19, fflags, 9
div x16, x20, x16
mulh x17, x13, x17
fclass.s x20, f18
csrrs x20, fflags, x0
fleq.s x16, f13, f16
csrrs x18, fflags, x0
li x2, 2415919056
c.sdsp x15, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x14, rne
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -6112749963441249968 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 65302090146578346 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.d x15, f14, f18
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x20, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
divuw x13, x17, x16
divuw x13, x14, x17
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
sraw x19, x18, x13
fnmadd.d f13, f16, f17, f20, dyn
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x14, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 7334334511337272251 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -224023997944159742 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f19, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 48
li x8, 2415919062
fsw f16, 5(x8)
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 8(sp)
fsgnjx.d f14, f18, f18
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
fence.i
fcvt.s.l f14, x16, rup
csrrs x19, fflags, x0
fcvt.d.lu f13, x20, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x19, -14
divu x13, x18, x13
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 5(x8)
sraiw x19, x16, 27
fence.i
li x8, 2415919066
sw x14, 11(x8)
srai x17, x18, 42
fli.s f15, min
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x10, 2415919070
c.ld x14, 8(x10)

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