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
li x13, 0x59c24ee479cd9ca4
li x14, 0xc26a6e2cc65369d2
li x15, 0x5f6e3cecf607f3e6
li x16, 0xef603fd3bc0336c8
li x17, 0xe1606dbb2fff908b
li x18, 0xeb80f2c9b578c833
li x19, 0x8888e6c0572bc850
li x20, 0x6957bdbcff78df19
li x8, 0xc80b0de2ea3797e1
fmv.d.x f13, x8
li x8, 0xc78ff1b865e7c166
fmv.d.x f14, x8
li x8, 0xb79165a02b16dbfa
fmv.d.x f15, x8
li x8, 0xbb9a9f0e7aec14ae
fmv.d.x f16, x8
li x8, 0x36ab730b5726832
fmv.d.x f17, x8
li x8, 0x8495c8f284243fed
fmv.d.x f18, x8
li x8, 0xe02bc6265eab6b9b
fmv.d.x f19, x8
li x8, 0xaeb38c0516d0044d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe0b67ecc8fe2c8c7
sd x10, 0(x9)
li x10, 0xfc779e14134a87f2
sd x10, 8(x9)
li x10, 0x409ecb2846d54987
sd x10, 16(x9)
li x10, 0x28df9c4818f10a87
sd x10, 24(x9)
li x10, 0xc99075d199858a6b
sd x10, 32(x9)
li x10, 0xb5cd09536455fd7
sd x10, 40(x9)
li x10, 0x4d90695d78e2b708
sd x10, 48(x9)
li x10, 0xec8809c80e5ff82c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
remw x14, x15, x18
c.addw x13, x15
feq.d x17, f16, f18
csrrs x18, fflags, x0
fcvt.d.w f14, x15
csrrs x13, fflags, x0
fence.tso
fence.i
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x13, x17
slli x20, x17, 63
fround.d f19, f20, rne
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x13
c.andi x13, -29
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
feq.s x15, f20, f16
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x20, x18
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f15, f19, f16
csrrs x18, fflags, x0
li x2, 2415919061
c.lwsp x18, 12(sp)
fdiv.d f13, f13, f18, dyn
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x17, x15, x13
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 7(x10)
fmadd.s f18, f13, f13, f18, dyn
csrrs x18, fflags, x0
fsgnjx.s f18, f14, f14
csrrs x14, fflags, x0
fence.i
addiw x14, x16, -513
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x16, x17
xor x20, x17, x19
fdiv.d f19, f16, f20, dyn
csrrs x16, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x10)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x19
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.d f20, f15, f15
csrrs x14, fflags, x0
c.add x15, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x20, x18, x15
li x2, 2415919047
c.lwsp x13, 0(sp)
fcvt.wu.d x14, f13, rup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x14, x17, 1246
fmsub.d f13, f13, f13, f13, dyn
csrrs x17, fflags, x0
fleq.d x19, f20, f18
csrrs x20, fflags, x0
c.addi16sp sp, 16
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -4531707580349482420
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x18, dscratch0, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
c.andi x15, -2
fmul.d f18, f14, f14, dyn
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x14
csrrs x20, fflags, x0
li x18, -9223372036854775807
csrrs x13, mcause, x18
fsgnjn.s f13, f18, f14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x14, 18
fence.i
sltu x18, x16, x13
rem x14, x20, x17
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
c.mv x15, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x17
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x16, rmm
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sraiw x17, x17, 7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x18, x19
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 9(x10)
fmsub.d f15, f18, f17, f17, dyn
csrrs x15, fflags, x0
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
srlw x20, x20, x18
fence.i
fcvt.s.lu f18, x18, dyn
csrrs x15, fflags, x0
li x19, -6158995229402594470
csrrc x16, cycle, x19
remuw x14, x19, x14
c.or x14, x14
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x11)
mulw x14, x15, x18
fence.i
fence.i
li x20, 24
csrrc x18, fflags, x20
rem x13, x15, x16
remu x17, x13, x16
divw x19, x20, x18
fsub.d f17, f14, f16, rtz
csrrs x19, fflags, x0
fli.d f13, 1.0
csrrs x19, fflags, x0
fmv.w.x f14, x16
csrrs x15, fflags, x0
flt.s x13, f14, f14
csrrs x18, fflags, x0
li x10, 2415919034
lb x20, 13(x10)
c.ebreak
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2256628701 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1821571881 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f14, f16, rup # Post data-sensitive cleanup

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