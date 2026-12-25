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
li x13, 0xd4691b44afdf6352
li x14, 0x35b742a332f3f1c7
li x15, 0x64aae8b5539b0a52
li x16, 0x5acbd55ae8fa3941
li x17, 0x963df2f41e8aa5af
li x18, 0xb187e8e322c7a6ee
li x19, 0x5aa74ce9e8307d65
li x20, 0x697fd49a22e435b5
li x8, 0xbe2587f73f59daf2
fmv.d.x f13, x8
li x8, 0x13756749d8e21d37
fmv.d.x f14, x8
li x8, 0x4767e5576e343f05
fmv.d.x f15, x8
li x8, 0xcd11a4e115b82528
fmv.d.x f16, x8
li x8, 0x1e3a3bf486fbddd3
fmv.d.x f17, x8
li x8, 0x3153eceb44ed5bb2
fmv.d.x f18, x8
li x8, 0x688a1f32f188b8c0
fmv.d.x f19, x8
li x8, 0xfb11de071b39e5e2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8be3be4a8ab5b30f
sd x10, 0(x9)
li x10, 0x355a8bdbf89c2cee
sd x10, 8(x9)
li x10, 0x1a2a9e9843beb12b
sd x10, 16(x9)
li x10, 0x251d840a924e9f1e
sd x10, 24(x9)
li x10, 0x91721cd95d350aa7
sd x10, 32(x9)
li x10, 0x9e44c8b412da4090
sd x10, 40(x9)
li x10, 0x61e152742694bd27
sd x10, 48(x9)
li x10, 0x1ae0a59e1f4140bc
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
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x8)
fminm.d f20, f18, f16
csrrs x16, fflags, x0
srl x13, x20, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
andi x17, x14, -483
div x15, x16, x13
fmul.d f19, f17, f14, dyn
csrrs x19, fflags, x0
fmv.x.d x17, f19
csrrs x15, fflags, x0
li x15, 597192786595187166
csrrw x14, cycle, x15
fence.i
fence.i
froundnx.d f16, f16, rdn
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x15, x18
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x20, x14
addiw x17, x14, -1116
fmul.s f19, f14, f15, rup
csrrs x14, fflags, x0
slli x14, x19, 37
fle.s x20, f20, f15
csrrs x17, fflags, x0
c.and x14, x13
fsub.d f19, f18, f19, dyn
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sltu x20, x17, x19
fcvt.d.lu f13, x13, rup
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x19, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f18, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fclass.d x20, f18
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f17, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addw x17, x19, x17
fli.s f13, 0x1.0p-4
csrrs x18, fflags, x0
fmadd.d f13, f16, f13, f13, rne
csrrs x17, fflags, x0
c.addiw x16, 7
fle.d x17, f18, f19
csrrs x20, fflags, x0
addiw x18, x18, -1337
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919063
c.swsp x19, 12(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x15, x19, x20
fsgnj.d f15, f14, f13
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addiw x13, -12
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 4(x12)
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x18
fminm.s f14, f17, f13
csrrs x19, fflags, x0
froundnx.d f20, f15, dyn
csrrs x19, fflags, x0
fence.i
li x11, 2415919070
c.lw x14, 16(x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x20, x13, 4
c.srai x14, 8
div x14, x20, x19
fcvt.s.lu f16, x19, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f15, f20, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
sra x18, x13, x17
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x13, x18
fcvt.d.l f13, x13, dyn
csrrs x18, fflags, x0
li x8, 2415919040
c.ld x15, 8(x8)
divuw x16, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x14, x20, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addi x16, 13
fnmsub.s f17, f19, f18, f14, rtz
csrrs x13, fflags, x0
subw x14, x15, x13
feq.d x19, f18, f19
csrrs x16, fflags, x0
fence.i
fleq.s x18, f13, f15
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fminm.d f20, f14, f16
csrrs x14, fflags, x0
fmul.s f17, f16, f15, rmm
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x16, x15
fnmadd.s f20, f15, f17, f13, dyn
csrrs x16, fflags, x0
c.srai x15, 62
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 9(x12)
c.addi x15, 19
csrrci x20, mcause, 21
fmaxm.s f18, f20, f16
csrrs x16, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
mulw x15, x19, x13
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 14(x11)
csrrs x18, fflags, x0
sll x17, x13, x20
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f19, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
slli x13, x19, 8
li x15, 1 # SDModel boundary_value: integer boundary operand
sraiw x17, x15, 17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup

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