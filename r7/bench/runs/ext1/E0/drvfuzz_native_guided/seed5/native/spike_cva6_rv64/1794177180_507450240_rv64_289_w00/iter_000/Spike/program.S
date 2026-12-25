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
li x13, 0xd979658eaeeb8300
li x14, 0x3a6cb430116c4ee
li x15, 0xf1818a8ef228a77f
li x16, 0x50429d484da7fe31
li x17, 0x6c4caf7756d151fb
li x18, 0xdbdc1167959584e4
li x19, 0x792a0a31c299c096
li x20, 0x659882594715df37
li x8, 0x1d09850bac71827a
fmv.d.x f13, x8
li x8, 0xbfd5464d00c57988
fmv.d.x f14, x8
li x8, 0xde95cfc8c6962cfd
fmv.d.x f15, x8
li x8, 0x9bc7fe4d51574397
fmv.d.x f16, x8
li x8, 0x68e6991ee513672c
fmv.d.x f17, x8
li x8, 0xb41c3c972a862be3
fmv.d.x f18, x8
li x8, 0x28b91ffdb7211b4f
fmv.d.x f19, x8
li x8, 0xfb0ce0cb9cb155ad
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd610f1517e33bd40
sd x10, 0(x9)
li x10, 0xf246137bca44f3c3
sd x10, 8(x9)
li x10, 0xe76c15bcca3a0edc
sd x10, 16(x9)
li x10, 0x690bb58d757590a4
sd x10, 24(x9)
li x10, 0x1b1185774ac84271
sd x10, 32(x9)
li x10, 0xdf4e4ad08a76487d
sd x10, 40(x9)
li x10, 0x8aad374576b56828
sd x10, 48(x9)
li x10, 0xb55e1a0d90b6cc05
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
fence.i
fcvt.s.l f20, x13, rtz
csrrs x14, fflags, x0
fleq.d x20, f18, f15
csrrs x17, fflags, x0
fence.i
fleq.s x16, f19, f17
csrrs x14, fflags, x0
remw x15, x14, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
mul x14, x17, x17
mulw x20, x13, x15
csrrci x14, dpc, 23
xori x15, x20, -1153
fsub.d f19, f18, f18, rdn
csrrs x20, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 15(x12)
addi x20, x18, -528
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slti x19, x16, 1349
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 2415919064
c.ld x14, 16(x8)
fle.d x19, f14, f20
csrrs x20, fflags, x0
fleq.s x13, f19, f17
csrrs x20, fflags, x0
fence.i
fsgnjn.d f17, f16, f13
csrrs x17, fflags, x0
div x17, x17, x13
csrrwi x19, frm, 17
csrrwi x16, dpc, 3
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli x15, x15, 61
fence.i
addi x18, x19, -2029
fsgnj.d f16, f13, f19
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x16, rtz
csrrs x20, fflags, x0
fsgnjx.d f16, f15, f15
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f16, f15, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.s f17, f17, f14, rmm
csrrs x17, fflags, x0
li x12, 2415919053
sh x13, 1(x12)
li x20, 4303133631606298279
csrrw x20, cycle, x20
fcvtmod.w.d x15, f18, rtz
csrrs x17, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 13(x10)
fminm.d f15, f14, f15
csrrs x18, fflags, x0
mul x19, x20, x13
lui x18, 647168
li x18, 8193592435735232263
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrs x13, mtval2, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x20, x14
li x12, 2415919049
lbu x18, 11(x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x16, 27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f14, f17, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x14, rdn
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x18
li x2, 2415919070
c.ldsp x20, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x16, fflags, x0
fmin.s f16, f17, f17
csrrs x20, fflags, x0
xori x20, x16, 193
fence.i
fli.d f14, 4.0
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 324088962253773771 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 6288804526506564086 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f15, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.and x15, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x19, x15, -1952
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 0(sp)
c.addw x13, x14
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 3(x9)
c.lui x19, 0x1f
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, dyn
csrrs x14, fflags, x0
fcvt.lu.s x18, f19, rne
csrrs x18, fflags, x0
li x10, 2415919068
lh x20, 5(x10)
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 9(x9)
csrrs x16, fflags, x0
fminm.s f13, f14, f17
csrrs x13, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 5(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fmaxm.d f17, f15, f18
csrrs x20, fflags, x0
mul x15, x20, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 397044012 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3670342858 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x18, x19, x15
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x20, dyn
csrrs x18, fflags, x0
c.addi16sp sp, 16
c.add x20, x19
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f20, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6338481127167948041
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x13, mscratch, x14
li x2, 2415919033
c.sdsp x14, 0(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.s f19, f16, f19, rne
csrrs x20, fflags, x0
fence.i
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 3(x10)
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 13(x11)
fnmadd.s f18, f18, f20, f20, rup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x17, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f15, f14, f20, dyn # Post data-sensitive cleanup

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