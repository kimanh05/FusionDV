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
li x13, 0x2ad6cbc53b561e2e
li x14, 0x6562d4fb84c16a7f
li x15, 0x624c96b7e59563e
li x16, 0x6a4746c64873fcbc
li x17, 0x2fed2bfb186e59a6
li x18, 0xaad7b85e99494c64
li x19, 0x156f5d943894c28
li x20, 0x54f031328b94ef2a
li x8, 0x82b86faaa9cb16b8
fmv.d.x f13, x8
li x8, 0xa3ff126c8505eb99
fmv.d.x f14, x8
li x8, 0x39fddcd57f67874d
fmv.d.x f15, x8
li x8, 0xe098ac1ac579d7e1
fmv.d.x f16, x8
li x8, 0xb88428134350d79c
fmv.d.x f17, x8
li x8, 0x4bca8ddd34b4a50d
fmv.d.x f18, x8
li x8, 0xeb56415bf1217c51
fmv.d.x f19, x8
li x8, 0xd7a326fffaeca4cc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x844b7fd9d9ea09ba
sd x10, 0(x9)
li x10, 0xee5e4d5272a75220
sd x10, 8(x9)
li x10, 0xa7dd69224114810e
sd x10, 16(x9)
li x10, 0xd06d98dc380f583e
sd x10, 24(x9)
li x10, 0x80f8bab40df730b
sd x10, 32(x9)
li x10, 0xfaf06d9c615342c7
sd x10, 40(x9)
li x10, 0x8b42077a43bee787
sd x10, 48(x9)
li x10, 0x29258aeb7ea8f52c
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
flt.s x14, f16, f15
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.d x14, f16
csrrs x19, fflags, x0
fcvt.wu.s x15, f19, dyn
csrrs x16, fflags, x0
fence.i
fcvt.s.lu f20, x19, dyn
csrrs x20, fflags, x0
divw x17, x20, x18
mul x18, x20, x15
li x9, 2415919043
fld f20, 3(x9)
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 48
fle.s x14, f18, f18
csrrs x20, fflags, x0
fnmadd.d f18, f18, f18, f20, rup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -7380442409380084096 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -2707123009579044066 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.slli x14, 40
remu x14, x18, x16
fence.i
flt.s x14, f19, f16
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sltiu x13, x17, 1931
fence.i
fle.s x19, f15, f16
csrrs x17, fflags, x0
c.ebreak
slli x17, x20, 30
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 59
fsgnjn.s f17, f15, f15
csrrs x17, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 6(x8)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f17, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, 31
li x12, 2415919051
lhu x15, 1(x12)
lui x16, 409600
fdiv.d f20, f15, f18, dyn
csrrs x18, fflags, x0
fminm.s f13, f16, f14
csrrs x15, fflags, x0
fadd.d f14, f18, f18, rne
csrrs x15, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 13(x12)
fcvt.wu.d x19, f13, dyn
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addi x15, 1
c.addiw x19, 10
csrrci x13, fcsr, 21
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 4(x10)
slliw x16, x13, 31
c.nop
li x9, 2415919037
c.ld x13, 8(x9)
fli.s f17, 0.625
csrrs x14, fflags, x0
fmsub.d f18, f19, f20, f14, dyn
csrrs x16, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 3(x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x12, 2415919051
ld x17, 9(x12)
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 1(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x19, x13, 34
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
mulhsu x15, x19, x20
fence.i
fminm.s f14, f20, f17
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x15, x15
divuw x13, x16, x17
fence.i
fmin.s f17, f17, f16
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 39
fence.i
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 8(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -7999969444416182319 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -1353256575304100158 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addw x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x20, fflags, x0
fsgnj.d f18, f17, f18
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srl x15, x14, x19
srli x16, x16, 48
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, 3
flt.s x18, f16, f13
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x17, x18, x14
fence.tso
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x19
fence.i
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x19, x16, 23
rem x20, x18, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x16, x19
fsgnjn.s f17, f13, f20
csrrs x16, fflags, x0
remuw x18, x17, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f18, f14, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f16 # Post data-sensitive cleanup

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