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
li x13, 0x2767888078c06f3c
li x14, 0xa923aa780cd720c6
li x15, 0x1527501705837cf4
li x16, 0x61cf5b5848b773de
li x17, 0x400e4bebec3a4084
li x18, 0xf87a3ab5e872faaf
li x19, 0xaacf547d0964ac7a
li x20, 0x1f5ad6a70eb625d2
li x8, 0xc516b1827594bdca
fmv.d.x f13, x8
li x8, 0xccd8e53062788169
fmv.d.x f14, x8
li x8, 0x9a65745e973cbe39
fmv.d.x f15, x8
li x8, 0x6beb4fcde8a81a71
fmv.d.x f16, x8
li x8, 0xd27ebaea68fc8f
fmv.d.x f17, x8
li x8, 0x10f607ce380ceabc
fmv.d.x f18, x8
li x8, 0xf8a1eef5e43ec9bf
fmv.d.x f19, x8
li x8, 0x6b304ad46f856235
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x53d823f6dc78e302
sd x10, 0(x9)
li x10, 0x1c0f7e01580fc3d7
sd x10, 8(x9)
li x10, 0xe6869359734fdb57
sd x10, 16(x9)
li x10, 0x7b3e70a8502132c
sd x10, 24(x9)
li x10, 0xd0902e038d98388
sd x10, 32(x9)
li x10, 0x39926b163ad438fb
sd x10, 40(x9)
li x10, 0xac8d3fca1ee76777
sd x10, 48(x9)
li x10, 0x657956bc031c4282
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
fcvt.d.l f16, x17, rmm
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x20, x13
csrrci x19, mcause, 4
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
remw x18, x20, x13
fle.d x16, f13, f13
csrrs x20, fflags, x0
fmadd.d f15, f16, f19, f19, rup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x19, x14, x13
fmul.d f14, f19, f14, rup
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x15, x17
fminm.d f17, f19, f15
csrrs x16, fflags, x0
fli.s f14, 0.75
csrrs x18, fflags, x0
csrrsi x20, mcause, 18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x18, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 26
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 0(x10)
fence.i
fltq.s x16, f15, f14
csrrs x15, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
addw x14, x15, x18
fence.i
li x2, 2415919064
c.swsp x17, 0(sp)
li x20, 4
csrrw x13, mcause, x20
fleq.d x13, f17, f16
csrrs x18, fflags, x0
fmin.s f18, f14, f14
csrrs x14, fflags, x0
mul x18, x18, x20
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x15, x17
li x18, 4602962731626579020
csrrc x20, dpc, x18
fround.s f16, f19, dyn
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f15, f16, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x17
csrrci x18, instret, 5
c.addi16sp sp, 16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x16, -26
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x13, x13, x15
fnmsub.s f19, f20, f20, f14, rdn
csrrs x19, fflags, x0
fence.i
li x2, 2415919067
c.ldsp x19, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x13, x19, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x13, 20
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x9)
fmadd.d f18, f14, f13, f17, rdn
csrrs x17, fflags, x0
xor x17, x18, x18
li x8, 2415919070
c.sw x13, 0(x8)
li x15, -1057670871269530001
csrrc x19, cycle, x15
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 2(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x17
fnmadd.s f14, f16, f18, f13, rmm
csrrs x20, fflags, x0
c.srli x13, 48
ori x15, x17, 910
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
mul x16, x13, x19
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 13(x11)
csrrs x17, fflags, x0
fminm.d f16, f17, f14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x20, x16, x18
slli x17, x16, 32
fadd.s f15, f13, f18, rmm
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f17, 4.0
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x14, x20, x15
fcvt.l.s x16, f18, dyn
csrrs x14, fflags, x0
li x8, 2415919043
sw x14, 1(x8)
fmin.d f15, f18, f14
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 41
fence.i
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x10)
xor x16, x15, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
srai x17, x17, 20
and x20, x17, x19
c.slli x20, 14
c.and x13, x13
fleq.d x13, f14, f20
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f14, f16, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x16, x15
fmadd.s f17, f16, f15, f17, rup
csrrs x13, fflags, x0
li x16, 21
csrrc x19, fcsr, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x18, x15, x15
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x9)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 8(x8)
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 2(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, rdn
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x19, x16, x18
froundnx.s f13, f15, rne
csrrs x17, fflags, x0
fcvt.w.s x17, f18, dyn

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