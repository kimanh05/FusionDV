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
li x13, 0xf7c1505147baf046
li x14, 0xee8e82c17207c323
li x15, 0xb7c3e982778582ec
li x16, 0x99adb0a3f7b456b9
li x17, 0x9b2c40385ad4e20f
li x18, 0xbb51e9fc6f260d2e
li x19, 0x757aa9969158333b
li x20, 0xe654e4026092656d
li x8, 0x950921af67d10462
fmv.d.x f13, x8
li x8, 0x3a529aa17e983ad5
fmv.d.x f14, x8
li x8, 0xbf55054dd556b6be
fmv.d.x f15, x8
li x8, 0x662d2088e0d2404e
fmv.d.x f16, x8
li x8, 0xbb8aa83d5168a6d2
fmv.d.x f17, x8
li x8, 0xb64b77a991913775
fmv.d.x f18, x8
li x8, 0x705714d8ca12b90f
fmv.d.x f19, x8
li x8, 0x898c8f58517f56dd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x884a11a47b5376c3
sd x10, 0(x9)
li x10, 0x89417755327021d3
sd x10, 8(x9)
li x10, 0xa942bb5abf127139
sd x10, 16(x9)
li x10, 0xd3f0139f848f1395
sd x10, 24(x9)
li x10, 0x62bed57e4ed7a5f6
sd x10, 32(x9)
li x10, 0x3778d3aa24458d55
sd x10, 40(x9)
li x10, 0x9e9c8a2c9971f303
sd x10, 48(x9)
li x10, 0x7d5a1a1791a0736e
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
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x20, -6
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f14, f18, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x17, f19, f13
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x17
sub x20, x14, x16
c.li x17, -32
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.d f14, f19, f20
csrrs x20, fflags, x0
div x18, x14, x15
fcvt.l.s x19, f13, rup
csrrs x15, fflags, x0
fence.i
csrrci x20, dscratch0, 17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x18, rne
csrrs x17, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 5(x12)
fence.i
li x8, 2415919039
c.sd x15, 0(x8)
fcvt.s.wu f16, x20, rtz
csrrs x19, fflags, x0
div x15, x18, x14
csrrci x19, dpc, 18
c.li x16, -28
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x16, rtz
csrrs x16, fflags, x0
fmadd.s f16, f18, f15, f20, dyn
csrrs x16, fflags, x0
li x2, 2415919044
c.ldsp x14, 16(sp)
fmul.d f15, f19, f19, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2023052448 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2422892230 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f17, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x16
c.or x14, x13
fmaxm.d f19, f17, f20
csrrs x16, fflags, x0
divw x14, x15, x14
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 9(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f16, f15, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
slt x19, x18, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -5804352500892594306 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1181498070297007920 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.xor x15, x14
fminm.d f16, f16, f18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
remu x18, x14, x18
c.xor x13, x15
li x8, 2415919053
fld f16, 8(x8)
csrrs x18, fflags, x0
fence.i
li x20, 852045381448471833
csrrw x16, mscratch, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x8, 2415919043
c.sd x14, 0(x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x17, x13
flt.s x20, f14, f13
csrrs x18, fflags, x0
fsgnjn.s f16, f20, f14
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x20, 23
mulhu x13, x16, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
or x20, x17, x15
fence.i
c.nop
sraiw x16, x20, 29
fcvt.l.d x13, f14, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x19
csrrs x13, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 7(x11)
li x8, 2415919068
fsd f20, 5(x8)
csrrs x15, fflags, x0
li x11, 2415919040
c.lw x14, 0(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 0(x8)
csrrs x15, fflags, x0
fcvt.wu.s x15, f14, rtz
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x16, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
srai x15, x19, 5
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.d f17, f14, rne
csrrs x14, fflags, x0
andi x13, x20, -1522
fround.s f14, f19, dyn
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x15, x17
feq.s x16, f13, f18
csrrs x20, fflags, x0
srli x15, x16, 49
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
subw x13, x17, x20
divuw x17, x19, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x15
fence.i
fminm.d f16, f14, f17
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
csrrci x13, fcsr, 8
fnmadd.s f17, f13, f13, f19, rmm
csrrs x20, fflags, x0
fmaxm.s f13, f15, f14
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -18
froundnx.s f15, f14, rdn
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand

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