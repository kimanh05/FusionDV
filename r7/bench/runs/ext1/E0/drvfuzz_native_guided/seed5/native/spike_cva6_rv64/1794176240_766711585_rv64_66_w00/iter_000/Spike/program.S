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
li x13, 0xd9a101fbcf755e4a
li x14, 0x90194a0abc3647da
li x15, 0xa22cce6d5f6e707
li x16, 0x76cf625dbcddf159
li x17, 0x9f48ccd243dad14e
li x18, 0x9d561f3c674bb023
li x19, 0xb30b9465803e54bb
li x20, 0xe29747398a8cc2ae
li x8, 0x9bc884af60f45d58
fmv.d.x f13, x8
li x8, 0xc7fe3e6f7c166232
fmv.d.x f14, x8
li x8, 0xf1ab70bfb8f2a3d0
fmv.d.x f15, x8
li x8, 0x3300a4dca98ad396
fmv.d.x f16, x8
li x8, 0xe71858913718af6
fmv.d.x f17, x8
li x8, 0xc94ab65884d28dbe
fmv.d.x f18, x8
li x8, 0xd68c69a5e47a3897
fmv.d.x f19, x8
li x8, 0x4a72a6895fdd4b7d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4a6623baa256fef
sd x10, 0(x9)
li x10, 0x68f68b175470315b
sd x10, 8(x9)
li x10, 0x3969ab280d9fdc09
sd x10, 16(x9)
li x10, 0xd810543aa3cf6b58
sd x10, 24(x9)
li x10, 0xdaeb00096814b5d8
sd x10, 32(x9)
li x10, 0x85bae0c44d5f811b
sd x10, 40(x9)
li x10, 0xfc1e71f389a44dbf
sd x10, 48(x9)
li x10, 0x24f2620ef6fc418d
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
fdiv.s f20, f14, f15, rtz
csrrs x19, fflags, x0
fli.s f14, 0x1.0p-16
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fdiv.d f18, f13, f13, dyn
csrrs x13, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, dyn
csrrs x14, fflags, x0
c.addi16sp sp, 16
fleq.d x13, f18, f19
csrrs x18, fflags, x0
c.srai x15, 16
sltu x13, x14, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.xor x13, x13
fence.i
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x19, x14, x18
fltq.d x19, f16, f20
csrrs x19, fflags, x0
fcvt.d.w f14, x18
csrrs x13, fflags, x0
fminm.d f17, f13, f13
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x14, dyn
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.s f15, f16, f19, dyn
csrrs x19, fflags, x0
divw x17, x14, x15
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 2(x11)
csrrci x17, dcsr, 22
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.slli x13, 40
fmin.d f16, f17, f18
csrrs x18, fflags, x0
li x2, 2415919050
c.swsp x20, 16(sp)
csrrwi x14, dscratch1, 0
c.li x13, 30
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x14, x13, 26
ori x20, x20, 785
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x15, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x18, x16
li x8, 2415919039
fsw f13, 7(x8)
csrrs x19, fflags, x0
fleq.s x15, f19, f15
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -30
fsub.s f15, f20, f20, rdn
csrrs x13, fflags, x0
div x19, x18, x13
fmul.s f20, f15, f17, rmm
csrrs x20, fflags, x0
c.ebreak
fcvtmod.w.d x19, f16, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraw x18, x13, x18
fmsub.s f14, f19, f14, f19, dyn
csrrs x19, fflags, x0
fleq.s x18, f17, f15
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
c.li x19, 12
divw x20, x17, x19
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x17, -5
li x11, 2415919046
sh x15, 15(x11)
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 11(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srai x14, x17, 36
and x13, x16, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x15, fflags, x0
fmaxm.s f15, f20, f17
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x14, fflags, x0
fminm.d f16, f13, f20
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x15, x19
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sltu x13, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x19, x18, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.and x14, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8341216563963169885 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4819655332939710554 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x13, x14, x20
fcvt.wu.d x20, f19, rup
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f16, f18, f15
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x18, x16, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x13, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
subw x17, x15, x16
fence.i
slti x15, x17, -1505
flt.d x18, f16, f13
csrrs x14, fflags, x0
addw x17, x20, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i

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