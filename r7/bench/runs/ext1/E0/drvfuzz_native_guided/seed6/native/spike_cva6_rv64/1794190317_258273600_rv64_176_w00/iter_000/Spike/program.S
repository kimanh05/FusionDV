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
li x13, 0x84dbd8add1d6182d
li x14, 0x83e1aa18aad3c74e
li x15, 0x5485683f06cf87fa
li x16, 0xc3b6eabfd63ba80b
li x17, 0xe2f9c239a2ff85b9
li x18, 0xb67d3c5a06005188
li x19, 0x3ef11d42a82cd312
li x20, 0xdee28b4dc06f917b
li x8, 0xd338b8f5452b7539
fmv.d.x f13, x8
li x8, 0x569019475d8d2774
fmv.d.x f14, x8
li x8, 0xb81756f97c3fcc5a
fmv.d.x f15, x8
li x8, 0xe0433b331c8b2109
fmv.d.x f16, x8
li x8, 0x1cc2f5614b38cc90
fmv.d.x f17, x8
li x8, 0xcd8efae310189f0c
fmv.d.x f18, x8
li x8, 0x2e4ca03079301e98
fmv.d.x f19, x8
li x8, 0x6ec1f4a4275621e8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8f8d45e5678ed79e
sd x10, 0(x9)
li x10, 0xe0617d868f9abd2c
sd x10, 8(x9)
li x10, 0x5936ad67e7299af8
sd x10, 16(x9)
li x10, 0xa64ed6cee75aa0d8
sd x10, 24(x9)
li x10, 0xdad35d495f88f0fb
sd x10, 32(x9)
li x10, 0xbacd255bdecee662
sd x10, 40(x9)
li x10, 0x6e96e7d821b3082b
sd x10, 48(x9)
li x10, 0x34be0b586871cbc8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
fence.i
fence.i
fence.tso
c.or x13, x13
fli.d f14, 0x1.0p-7
csrrs x20, fflags, x0
andi x18, x20, -1029
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fdiv.d f17, f15, f16, dyn
csrrs x15, fflags, x0
fsgnjx.s f20, f15, f14
csrrs x17, fflags, x0
addw x17, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sltu x13, x18, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f18, f16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
xor x17, x14, x14
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x18, x13
fdiv.s f15, f18, f17, dyn
csrrs x15, fflags, x0
rem x17, x14, x15
li x19, -1172293088361957584
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x19, mtval2, x19
fadd.s f17, f17, f17, rne
csrrs x20, fflags, x0
slli x16, x13, 14
feq.d x19, f16, f15
csrrs x20, fflags, x0
feq.d x14, f17, f14
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
and x19, x13, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x18
rem x16, x16, x13
fminm.s f14, f18, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x11)
li x12, 2415919044
flw f13, 3(x12)
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x20, x13
li x16, -2414185783181460975
csrrs x16, cycle, x16
fence.i
li x2, 2415919057
c.ldsp x14, 8(sp)
fle.s x13, f19, f17
csrrs x18, fflags, x0
fcvt.l.d x20, f19, rne
csrrs x17, fflags, x0
mulhu x18, x13, x14
fence.i
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
addw x14, x15, x19
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x13, x15
fsqrt.s f13, f14, dyn
csrrs x15, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x12)
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 11(x8)
fence.i
fsgnj.d f14, f13, f13
csrrs x19, fflags, x0
fclass.s x20, f13
csrrs x13, fflags, x0
li x10, 2415919044
c.ld x14, 16(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1678743110804856566 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -3141264081624984244 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f19, min
csrrs x16, fflags, x0
fle.d x19, f19, f17
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.subw x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x18, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 34
fdiv.s f19, f16, f14, rup
csrrs x18, fflags, x0
fltq.s x19, f20, f20
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, 2005
fence.i
slt x16, x16, x18
fmadd.d f14, f17, f16, f16, dyn
csrrs x14, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 12(x11)
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x16, x14
fence.i
fsgnj.d f16, f17, f19
csrrs x17, fflags, x0
fle.s x18, f16, f19
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x19, x19, x13
remu x16, x20, x13
fcvt.d.s f19, f18
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x14, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x16, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f20, f13, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f13, 1.0
csrrs x15, fflags, x0
c.subw x14, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x19, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x20, 28
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srli x17, x17, 32
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x15, -5
fminm.d f15, f18, f16
csrrs x13, fflags, x0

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