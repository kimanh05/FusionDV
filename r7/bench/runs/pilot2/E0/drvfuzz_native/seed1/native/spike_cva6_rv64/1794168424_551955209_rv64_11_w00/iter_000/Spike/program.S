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
li x13, 0x2aef1fbeba0d2eab
li x14, 0xc37fe9407a8711d6
li x15, 0x72b483d0c5aa8ed5
li x16, 0x40d8eb4f35a15ee4
li x17, 0x590d93430d6048d9
li x18, 0xe33a9a9aab9108a7
li x19, 0xb71b46c4a3851de9
li x20, 0x33eb9dd07a7b614a
li x8, 0x51a3e39fa2ee0282
fmv.d.x f13, x8
li x8, 0x9f3f340a37637cea
fmv.d.x f14, x8
li x8, 0xd0e58bab6a645156
fmv.d.x f15, x8
li x8, 0xa7ff618ec490780f
fmv.d.x f16, x8
li x8, 0x130070bb1a2d8a3d
fmv.d.x f17, x8
li x8, 0x9bf88cfb559e5b46
fmv.d.x f18, x8
li x8, 0x1b96fe62ca6ce313
fmv.d.x f19, x8
li x8, 0xb00601a10ee40d3d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7a86ae34f5372d99
sd x10, 0(x9)
li x10, 0x3d6bd94b95ae1ff1
sd x10, 8(x9)
li x10, 0x46d75a2a6d5f1a2d
sd x10, 16(x9)
li x10, 0xa801286cd199b234
sd x10, 24(x9)
li x10, 0x3a16b59289c3bc52
sd x10, 32(x9)
li x10, 0x81ecda612eef4798
sd x10, 40(x9)
li x10, 0xbaaf140f1754faa5
sd x10, 48(x9)
li x10, 0x6e7c173d1c2027a9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x17, x18, x14
divw x14, x14, x16
fcvt.wu.s x15, f14, dyn
csrrs x15, fflags, x0
li x2, 2415919071
c.swsp x14, 4(sp)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x14
fmin.s f19, f15, f18
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
andi x20, x15, -1508
fmaxm.s f18, f13, f19
csrrs x14, fflags, x0
li x9, 2415919061
fsd f14, 10(x9)
csrrs x18, fflags, x0
fli.s f16, 65536.0
csrrs x18, fflags, x0
fence.i
srli x20, x18, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.mv x17, x15
remuw x14, x13, x14
divuw x13, x15, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x17
fcvt.s.wu f17, x19, dyn
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x20, -247
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x2, 2415919069
c.swsp x15, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.xor x13, x15
fsgnjx.s f15, f13, f16
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sra x17, x16, x15
fence.i
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x16, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3175211503 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1682403072 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f20, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
remw x13, x19, x20
c.lui x19, 0x2
fsgnj.d f13, f19, f18
csrrs x20, fflags, x0
mulh x17, x14, x20
fcvt.d.lu f17, x16, rne
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x20, 0xffff9
feq.s x20, f19, f19
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x19, x13
li x20, -3439910192074698117
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x18, dscratch0, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x13
fence.i
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x16, x14
li x20, -7247536849387127372
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x13, mscratch, x20
fence.i
xori x18, x15, -1627
addi x14, x18, 213
mulh x15, x19, x17
fcvt.l.d x20, f17, rne
csrrs x15, fflags, x0
li x8, 2415919070
c.lw x15, 4(x8)
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x16, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xori x15, x15, -1163
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3367275720 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3684700785 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.d f15, f15, f15, rup
csrrs x17, fflags, x0
fence.i
fmsub.d f16, f15, f15, f16, rne
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, rtz
csrrs x14, fflags, x0
fence.i
c.nop
fcvt.w.d x17, f20, rmm
csrrs x20, fflags, x0
fleq.s x13, f15, f17
csrrs x18, fflags, x0
flt.s x20, f18, f14
csrrs x20, fflags, x0
froundnx.s f19, f15, dyn
csrrs x14, fflags, x0
fnmadd.d f14, f17, f16, f18, rdn
csrrs x19, fflags, x0
fnmadd.d f16, f20, f18, f18, rmm
csrrs x17, fflags, x0
fminm.d f18, f20, f14
csrrs x20, fflags, x0
flt.d x20, f15, f15
csrrs x18, fflags, x0
fcvt.s.wu f18, x18, rne
csrrs x17, fflags, x0
fcvt.lu.d x16, f18, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.d f15, f19, f14, dyn
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -318401421920577868 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8691716602457336303 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f17, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x19, x14
li x20, -4592627212810910592
csrrw x18, time, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srai x14, x14, 22
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fsgnjx.s f15, f20, f18
csrrs x19, fflags, x0
li x10, 2415919045
lw x13, 11(x10)
csrrsi x17, time, 9
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x15
fltq.s x19, f14, f17
csrrs x15, fflags, x0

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