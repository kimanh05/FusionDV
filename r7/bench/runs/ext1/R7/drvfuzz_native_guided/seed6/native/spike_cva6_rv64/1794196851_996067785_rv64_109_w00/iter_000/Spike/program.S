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
li x13, 0x98c328ee0643e8fe
li x14, 0x3ad82105399c29e8
li x15, 0x63f0a05c1ffd195f
li x16, 0x9fd235cb33e8537d
li x17, 0x52221c5cd15984ec
li x18, 0x747eae25fa61905e
li x19, 0xccfd66dc3c59f069
li x20, 0x39bfae3e2e3df0d7
li x8, 0xf244aae0b5f40233
fmv.d.x f13, x8
li x8, 0x344992641102447d
fmv.d.x f14, x8
li x8, 0x3858b8dc0593aa68
fmv.d.x f15, x8
li x8, 0x2683e016125fa8e7
fmv.d.x f16, x8
li x8, 0xb5716d51bd2f07b
fmv.d.x f17, x8
li x8, 0xba119aae7a52f7d7
fmv.d.x f18, x8
li x8, 0x2c15f7237702fc65
fmv.d.x f19, x8
li x8, 0x61422ab20a227ff7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xda9961fc12d6ee25
sd x10, 0(x9)
li x10, 0x9ca85367ee119f9b
sd x10, 8(x9)
li x10, 0x9cf890c5a2867752
sd x10, 16(x9)
li x10, 0x833f3f27a9c6ed0c
sd x10, 24(x9)
li x10, 0xd5d602f0816ad4ce
sd x10, 32(x9)
li x10, 0xc4c90ade231f658a
sd x10, 40(x9)
li x10, 0x9b9dcea68b4701e1
sd x10, 48(x9)
li x10, 0x3b592f1243ecef74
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
remw x15, x17, x14
froundnx.s f19, f18, dyn
csrrs x17, fflags, x0
rem x16, x19, x15
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x20, x17, x19
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x20, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.d x13, f15, f19
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fmv.d.x f13, x16
csrrs x15, fflags, x0
li x8, 2415919059
lh x13, 4(x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fli.d f20, 3.0
csrrs x13, fflags, x0
fence.i
fence.i
fence.i
li x12, 2415919035
c.sd x14, 0(x12)
c.addi x13, -8
fcvt.s.d f16, f16, dyn
csrrs x20, fflags, x0
sllw x15, x19, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
fadd.d f16, f13, f17, rne
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 46
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sll x16, x17, x16
fcvt.l.d x20, f18, rtz
csrrs x18, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 16(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.d f15, f19, f16, f20, dyn
csrrs x20, fflags, x0
fnmsub.s f13, f17, f16, f18, rne
csrrs x18, fflags, x0
remw x17, x19, x16
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x16, x13
fence.tso
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x15, x20, 8
fli.s f15, 128.0
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x17, x19, x17
fmv.w.x f20, x16
csrrs x19, fflags, x0
remu x13, x19, x18
fminm.s f16, f20, f20
csrrs x19, fflags, x0
fmin.d f19, f15, f16
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.d f18, f14, f14, f18, rdn
csrrs x18, fflags, x0
fsgnjn.s f13, f16, f14
csrrs x16, fflags, x0
fleq.s x14, f15, f16
csrrs x17, fflags, x0
csrrwi x17, fflags, 5
li x2, 2415919054
c.sdsp x19, 0(sp)
fmaxm.s f18, f13, f20
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f16, f17, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.d f13, f16, f20, f19, dyn
csrrs x17, fflags, x0
fcvtmod.w.d x17, f14, rtz
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919056
c.ld x14, 16(x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x17, 24
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x20, x17, x13
fmsub.d f17, f16, f17, f17, dyn
csrrs x13, fflags, x0
fence.i
fltq.d x15, f13, f15
csrrs x18, fflags, x0
subw x20, x16, x15
fence.i
divuw x15, x13, x17
li x9, 2415919052
sd x15, 4(x9)
fnmsub.d f13, f15, f16, f18, rtz
csrrs x19, fflags, x0
xori x16, x19, -1708
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x15, fflags, x0
c.and x14, x13
fcvt.s.lu f15, x14, rne
csrrs x15, fflags, x0
mulhsu x18, x14, x15
mul x14, x16, x17
fcvt.d.wu f16, x17
csrrs x15, fflags, x0
divuw x17, x18, x20
li x8, 2415919060
lbu x17, 7(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
slli x18, x16, 35
csrrci x20, cycle, 14
remuw x17, x18, x17
fmaxm.s f17, f19, f14
csrrs x20, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 8(x8)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f16, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919068
lw x18, 15(x12)
fle.s x20, f20, f18
csrrs x18, fflags, x0
fence.i
fsgnj.s f17, f13, f20
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fclass.s x13, f15
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x17, x20, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x14, -26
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