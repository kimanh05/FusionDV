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
li x13, 0x9ee2c99007e9b73e
li x14, 0x9a719cb90bf91f1f
li x15, 0xaea97a645e56fd
li x16, 0x37c598fcf0311e76
li x17, 0x845443119f585601
li x18, 0xd872b6aaf06ac255
li x19, 0xff8ba41f07f105f7
li x20, 0x2c9eaca0fd7b03a9
li x8, 0x62ba290b9797bad1
fmv.d.x f13, x8
li x8, 0xaaac607dc6e5a1dc
fmv.d.x f14, x8
li x8, 0xb50db683185eda93
fmv.d.x f15, x8
li x8, 0x5778a7ce5f16461e
fmv.d.x f16, x8
li x8, 0x8236c5298baf3c15
fmv.d.x f17, x8
li x8, 0x5501d248be7304cb
fmv.d.x f18, x8
li x8, 0x23d611d03488aecd
fmv.d.x f19, x8
li x8, 0xe84c5436aa8d1210
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x15cffa18da3a52f8
sd x10, 0(x9)
li x10, 0x34da50ea42c6f161
sd x10, 8(x9)
li x10, 0x4aa218c9e8972dc
sd x10, 16(x9)
li x10, 0x90f995ac31c8989c
sd x10, 24(x9)
li x10, 0xbead089ee537b437
sd x10, 32(x9)
li x10, 0xe89fd98f0e433de5
sd x10, 40(x9)
li x10, 0x65e3f41d0b723752
sd x10, 48(x9)
li x10, 0xba8ba51772c21f61
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919046
c.ldsp x15, 8(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
andi x13, x13, -707
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x14
c.addi x17, 16
fmul.d f15, f17, f19, rdn
csrrs x18, fflags, x0
mulhu x19, x19, x19
c.li x15, -31
slli x18, x17, 60
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
divw x17, x19, x13
fcvt.s.l f16, x14, rdn
csrrs x18, fflags, x0
fence.i
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x13
fadd.d f16, f15, f19, rdn
csrrs x13, fflags, x0
srl x16, x15, x14
froundnx.d f17, f16, rdn
csrrs x18, fflags, x0
fsub.s f14, f16, f18, rne
csrrs x15, fflags, x0
fleq.s x18, f19, f17
csrrs x20, fflags, x0
c.addi x19, 2
mulhsu x20, x13, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x18, x17, 42
fltq.s x19, f13, f19
csrrs x16, fflags, x0
li x11, 2415919056
sd x15, 15(x11)
fence.i
fleq.d x13, f13, f15
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f13, f17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x15, x17, 13
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x8)
divuw x19, x15, x19
fleq.d x14, f13, f19
csrrs x17, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x11)
li x2, 2415919033
c.ldsp x19, 0(sp)
c.addiw x17, -32
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x17, x20, 1
fmin.s f18, f15, f14
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x19, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 19
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 10(x12)
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x19, x17, x14
fence.i
fli.d f20, -1.0
csrrs x16, fflags, x0
li x2, 2415919033
c.swsp x20, 0(sp)
remu x19, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 7(x10)
fmax.s f18, f14, f16
csrrs x20, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 13(x10)
fmv.x.w x14, f17
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
and x17, x16, x13
fmadd.s f13, f18, f16, f16, rne
csrrs x20, fflags, x0
li x12, 2415919065
ld x20, 15(x12)
fli.s f14, 0.375
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.s f19, f20, f20
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x9)
li x13, 1124085844
csrrw x19, dcsr, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
remuw x16, x18, x19
fltq.s x17, f14, f20
csrrs x13, fflags, x0
fli.s f15, 0x1.0p-16
csrrs x18, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 2(x8)
fcvt.d.lu f15, x15, dyn
csrrs x18, fflags, x0
rem x17, x19, x18
andi x16, x16, 1865
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x13
fcvt.s.w f20, x16, dyn
csrrs x17, fflags, x0
c.addi x16, -27
fleq.s x17, f20, f20
csrrs x15, fflags, x0
fltq.d x13, f17, f20
csrrs x14, fflags, x0
li x10, 2415919043
fld f18, 8(x10)
csrrs x20, fflags, x0
fround.d f18, f13, rne
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -2378871553195781583 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8033556650386084112 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f14, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -122849896391382907
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrw x14, instret, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 39
fence.i
sub x15, x13, x15
fminm.d f14, f16, f17
csrrs x17, fflags, x0
and x13, x13, x13
li x13, 7528160649572158317
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrw x15, mtval2, x13
lui x17, 217088
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
fclass.s x15, f14
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sll x18, x20, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, 16
fence.i
li x10, 2415919047
sh x17, 11(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f14, f16, rdn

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