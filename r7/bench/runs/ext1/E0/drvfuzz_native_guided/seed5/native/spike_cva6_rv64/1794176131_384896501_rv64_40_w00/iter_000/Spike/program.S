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
li x13, 0xfe62de57513934fa
li x14, 0xebb3e24d55101321
li x15, 0x7466dad33a16c53f
li x16, 0x7db2272f034acb75
li x17, 0x574712c7637f1e3
li x18, 0x65069521e2c6c0b0
li x19, 0xe2216e70e5187afd
li x20, 0x9e3155549c696670
li x8, 0x2c3c2677f184b2a4
fmv.d.x f13, x8
li x8, 0xef30c895f54cbd6f
fmv.d.x f14, x8
li x8, 0x80c2364b09b7bca9
fmv.d.x f15, x8
li x8, 0xd4a7839b0e0bab3b
fmv.d.x f16, x8
li x8, 0xa3efee432c49f34c
fmv.d.x f17, x8
li x8, 0xf107a64b8c244
fmv.d.x f18, x8
li x8, 0x9516a3044bdf10af
fmv.d.x f19, x8
li x8, 0x1dbb83b3fa835b6b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9e6829365ec967f1
sd x10, 0(x9)
li x10, 0xf5ac7388aefc590c
sd x10, 8(x9)
li x10, 0x892974076c3b5bc4
sd x10, 16(x9)
li x10, 0xabe982e987292df0
sd x10, 24(x9)
li x10, 0xa911c3efd4dddf57
sd x10, 32(x9)
li x10, 0xcd25be01974110ba
sd x10, 40(x9)
li x10, 0x26e7447ed8672ce5
sd x10, 48(x9)
li x10, 0x6427fccb43f4a5e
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
c.sub x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919056
lw x13, 16(x11)
c.add x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.s x20, f15, dyn
csrrs x17, fflags, x0
li x19, -9223372036854775805
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x14, mcause, x19
feq.s x13, f20, f15
csrrs x20, fflags, x0
fence.i
fcvt.s.wu f14, x18, rdn
csrrs x15, fflags, x0
fence.i
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 5(x10)
li x9, 2415919071
lwu x17, 9(x9)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x8)
sraw x20, x18, x13
fmin.d f16, f18, f15
csrrs x19, fflags, x0
remw x14, x19, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
fle.s x15, f14, f17
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x18, x17, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f18, f19, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
xori x13, x20, -1139
fleq.d x20, f18, f15
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fdiv.s f17, f17, f20, dyn
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x18, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x13
csrrs x13, fflags, x0
feq.s x19, f15, f20
csrrs x15, fflags, x0
li x17, 2341595572781652132
csrrs x19, dpc, x17
fmv.x.w x20, f17
csrrs x14, fflags, x0
csrrwi x13, frm, 26
mulhsu x18, x13, x14
c.li x17, 20
li x2, 2415919049
c.sdsp x20, 0(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
c.or x15, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 42
fcvt.s.w f14, x16, rup
csrrs x16, fflags, x0
fence.i
fence.i
fence.i
fmaxm.d f17, f18, f15
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x13
feq.d x16, f14, f19
csrrs x15, fflags, x0
c.ebreak
c.li x18, 5
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, -2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.l.d x19, f20, rmm
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f14, f18, f18
csrrs x18, fflags, x0
c.andi x15, 9
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2080035622 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 580012266 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f17, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraw x15, x16, x18
fcvt.s.w f16, x14, dyn
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x16
c.srli x15, 1
fmadd.s f15, f15, f19, f19, dyn
csrrs x19, fflags, x0
fnmadd.d f13, f19, f14, f16, rne
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, rdn
csrrs x16, fflags, x0
fleq.s x13, f15, f18
csrrs x20, fflags, x0
fmul.s f20, f18, f17, rne
csrrs x13, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 8(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.wu f16, x18, rtz
csrrs x20, fflags, x0
remu x16, x17, x20
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f13, f19, f17
csrrs x14, fflags, x0
divuw x14, x20, x20
fleq.d x15, f17, f14
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x17, x20
mulh x18, x19, x18
fmsub.d f18, f18, f13, f18, rne
csrrs x15, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 10(x10)
fence.i
c.srai x13, 22
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 11(x12)
feq.d x14, f20, f18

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