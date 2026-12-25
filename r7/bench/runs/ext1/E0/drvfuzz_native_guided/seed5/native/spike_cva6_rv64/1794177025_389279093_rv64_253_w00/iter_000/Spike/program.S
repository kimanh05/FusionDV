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
li x13, 0x20779e8629e6fa8b
li x14, 0x2bdd979fe1fe7917
li x15, 0xcb280134e7a1fb7e
li x16, 0x8f3aa1df5dec7c88
li x17, 0x73e0831f19f14d7
li x18, 0x6ecabbbeef64e8c5
li x19, 0xb68d9a8508b5a3f9
li x20, 0x581fe27872495d80
li x8, 0x841cfde55a6a5e91
fmv.d.x f13, x8
li x8, 0x1a31a6567b088a94
fmv.d.x f14, x8
li x8, 0x1e85caf2e9de678a
fmv.d.x f15, x8
li x8, 0x34fba9cda5960dc6
fmv.d.x f16, x8
li x8, 0x7906f79520d26e4a
fmv.d.x f17, x8
li x8, 0xe20b048d94966714
fmv.d.x f18, x8
li x8, 0x7cad2bb7f8268c51
fmv.d.x f19, x8
li x8, 0xb1f34e2755921a3f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x892b98b3ae250a58
sd x10, 0(x9)
li x10, 0x30f4ab7a14b27155
sd x10, 8(x9)
li x10, 0xa0f48fa4318ab939
sd x10, 16(x9)
li x10, 0x26d73228935e942f
sd x10, 24(x9)
li x10, 0xf51ceb5b8c17f219
sd x10, 32(x9)
li x10, 0x4551abc3bfb20be5
sd x10, 40(x9)
li x10, 0xad8da997642dfeb0
sd x10, 48(x9)
li x10, 0x52a02b4052fe5a66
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
c.subw x15, x15
fcvt.w.s x19, f18, dyn
csrrs x19, fflags, x0
fsgnjx.s f17, f13, f19
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fsub.s f15, f14, f17, dyn
csrrs x13, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x11)
div x13, x19, x19
srl x20, x15, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
c.slli x16, 48
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 8(x11)
fsqrt.d f15, f20, rtz
csrrs x16, fflags, x0
fcvt.d.w f19, x18
csrrs x20, fflags, x0
fence.i
feq.d x20, f14, f13
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 7(x10)
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x16, -11
fcvt.wu.d x14, f15, rup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.lu.s x13, f14, rtz
csrrs x17, fflags, x0
c.li x15, 14
slt x19, x18, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, -30
c.andi x13, -19
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.subw x13, x13
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 12(x12)
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.s x15, f18, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f15, f17, f14
csrrs x17, fflags, x0
rem x19, x15, x19
froundnx.s f16, f18, rdn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
div x20, x16, x15
slti x20, x18, 1358
c.ebreak
fcvt.s.l f18, x20, dyn
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x20, x18
fminm.s f14, f18, f13
csrrs x20, fflags, x0
flt.d x17, f14, f14
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f19, f15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sltu x13, x18, x13
csrrci x19, mcause, 13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
fmin.d f14, f13, f17
csrrs x16, fflags, x0
sraw x20, x16, x13
csrrwi x16, frm, 21
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x15, x16, 1168
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x19, x20, x17
mulh x17, x17, x14
fence.i
remw x15, x20, x14
fcvt.wu.s x15, f17, rdn
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x19, x14
fltq.s x15, f18, f20
csrrs x15, fflags, x0
fmsub.s f16, f17, f13, f15, dyn
csrrs x13, fflags, x0
fsgnjx.d f15, f16, f13
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x16
fmsub.s f18, f16, f20, f20, rne
csrrs x18, fflags, x0
fsgnj.s f16, f17, f15
csrrs x17, fflags, x0
fence.i
c.andi x14, 16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x14, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, dyn
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sltu x18, x18, x13
fminm.d f13, f19, f14
csrrs x18, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 14(x11)
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
fmul.s f17, f17, f16, rup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 27
slti x13, x18, -1174
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x18
fence.i
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 1(x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x19, x17, 10
fence.i
lui x17, 925696
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
div x18, x14, x19
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f14, f16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x16, x18, x18
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access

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