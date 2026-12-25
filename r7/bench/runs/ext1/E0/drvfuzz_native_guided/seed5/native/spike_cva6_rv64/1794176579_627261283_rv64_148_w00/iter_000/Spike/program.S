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
li x13, 0xe2c12252143c1bc9
li x14, 0xf0e09578a0330d05
li x15, 0xe65b17721ae4bb57
li x16, 0x15514e7d943ea9bb
li x17, 0x62701b6f349ef40f
li x18, 0x5e6e7c064a50bf21
li x19, 0x5db42c4da97f0b37
li x20, 0x28446e5cf27140f7
li x8, 0x5a0f4cb626e97c1c
fmv.d.x f13, x8
li x8, 0xcb983df10fac4e00
fmv.d.x f14, x8
li x8, 0xf76a30d31fed0238
fmv.d.x f15, x8
li x8, 0x9b234032ee7c940c
fmv.d.x f16, x8
li x8, 0x59d5ed38fc838f45
fmv.d.x f17, x8
li x8, 0x707c2e47b10f58a1
fmv.d.x f18, x8
li x8, 0xa5b32ee4f9ffd17f
fmv.d.x f19, x8
li x8, 0x4ebd3cb256d7b680
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x844c2218d595b64b
sd x10, 0(x9)
li x10, 0x3f25e4e380460dd1
sd x10, 8(x9)
li x10, 0x98c5b173a99ae71c
sd x10, 16(x9)
li x10, 0xdfc3563401796cf6
sd x10, 24(x9)
li x10, 0xb55f2ea01451f21f
sd x10, 32(x9)
li x10, 0x5f5abfb7a34b28e3
sd x10, 40(x9)
li x10, 0x607d756fc07ddb3c
sd x10, 48(x9)
li x10, 0xa7ab7f0b100a1ea8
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
fmin.d f15, f13, f15
csrrs x13, fflags, x0
remuw x17, x15, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
c.slli x20, 21
xori x20, x14, 984
fcvt.s.lu f17, x13, rtz
csrrs x14, fflags, x0
c.addw x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -6509696500220186037 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 7403674268929924302 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.l.s x14, f14, rmm
csrrs x14, fflags, x0
mulw x14, x19, x20
ori x13, x19, 89
fcvtmod.w.d x14, f19, rtz
csrrs x15, fflags, x0
c.srli x13, 10
fcvt.lu.s x19, f19, rdn
csrrs x15, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 4(x8)
csrrs x18, fflags, x0
c.li x15, -6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.d f16, f18, f17
csrrs x18, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 3(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f17, f18, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919049
c.sdsp x15, 8(sp)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f15, f19, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
slt x16, x14, x18
mulw x13, x20, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
sll x15, x20, x18
fcvt.l.d x19, f17, rne
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x14, x18, x17
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x13, x17
fence.i
mul x19, x15, x20
slti x17, x13, 1485
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fmsub.d f14, f20, f14, f17, rtz
csrrs x16, fflags, x0
fsub.s f15, f17, f18, dyn
csrrs x18, fflags, x0
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f20, f13, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slli x17, x19, 17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 26
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x16
fround.s f16, f20, rtz
csrrs x20, fflags, x0
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
fminm.s f13, f19, f18
csrrs x16, fflags, x0
c.lui x15, 0xfffe3
fence.i
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xori x16, x19, -5
li x18, -2293449255318918889
csrrw x13, mtval2, x18
c.ebreak
mulhsu x14, x14, x15
fsgnjx.s f15, f14, f14
csrrs x15, fflags, x0
fmul.d f15, f14, f18, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fcvt.d.l f20, x17, rdn
csrrs x16, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 11(x9)
fround.d f14, f20, dyn
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x15, 40
remuw x18, x14, x16
fcvt.wu.d x13, f14, dyn
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 25
fcvt.s.lu f18, x16, rne
csrrs x20, fflags, x0
remu x18, x16, x16
fmul.s f15, f13, f15, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.tso
sll x19, x18, x15
c.add x16, x13
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x9)
fmul.s f13, f15, f15, rmm
csrrs x13, fflags, x0
fcvt.w.s x17, f18, dyn
csrrs x14, fflags, x0
froundnx.s f15, f18, rmm
csrrs x17, fflags, x0
li x19, 1141380044
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrc x19, dcsr, x19
fence.tso
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
subw x17, x18, x14
remw x19, x15, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3395574852462111980 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -6617367855044573905 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f13, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fminm.s f13, f16, f18
csrrs x20, fflags, x0
froundnx.d f17, f16, dyn
csrrs x15, fflags, x0
c.andi x14, 6
li x10, 2415919044
lh x18, 14(x10)
flt.s x18, f18, f18
csrrs x13, fflags, x0
mulw x16, x20, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
sraiw x19, x18, 16
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x15, rup
csrrs x16, fflags, x0
andi x15, x15, -1654
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 9(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand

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