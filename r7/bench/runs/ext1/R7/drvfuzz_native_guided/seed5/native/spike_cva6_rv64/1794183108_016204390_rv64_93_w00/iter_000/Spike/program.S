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
li x13, 0x4b00c1588e733b8
li x14, 0x8e78516ea863a2e3
li x15, 0xc48af7a602d7b90
li x16, 0xb3eb8bb07c6afc7a
li x17, 0xf5b74482399f3bda
li x18, 0x3fe975277e36e228
li x19, 0xc42fc08519a5bf49
li x20, 0xbf4ab5b6e06124ef
li x8, 0x85ff8318bb33ac4a
fmv.d.x f13, x8
li x8, 0x7863a5bffc103271
fmv.d.x f14, x8
li x8, 0xde3709ab06447052
fmv.d.x f15, x8
li x8, 0xcb0ec620f8f99a4b
fmv.d.x f16, x8
li x8, 0x15b5bfffea0c9d0b
fmv.d.x f17, x8
li x8, 0xae5639bf2ad814fc
fmv.d.x f18, x8
li x8, 0xf045952a4c0e9741
fmv.d.x f19, x8
li x8, 0x65735d20904a7c18
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x443c1e27920d6b3e
sd x10, 0(x9)
li x10, 0xceb9249ad8ddd05b
sd x10, 8(x9)
li x10, 0x80e0ad40d418e00f
sd x10, 16(x9)
li x10, 0xf498116fef6d8a1e
sd x10, 24(x9)
li x10, 0x5d2c6af465f058dd
sd x10, 32(x9)
li x10, 0xd6c08984edebd32d
sd x10, 40(x9)
li x10, 0xdc02c3b5894efec6
sd x10, 48(x9)
li x10, 0x19313ce9eb4a92fb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x9, 2415919064
fsw f15, 7(x9)
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x18
li x9, 2415919034
fsw f14, 1(x9)
csrrs x15, fflags, x0
fence.i
fminm.s f15, f17, f19
csrrs x14, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f17, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x14, mtval, 11
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f17, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x13, -18
fcvt.d.s f20, f17
csrrs x14, fflags, x0
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 46
li x12, 2415919043
fld f16, 11(x12)
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 8(sp)
fcvt.wu.s x19, f15, rtz
csrrs x13, fflags, x0
fcvt.d.wu f15, x18
csrrs x16, fflags, x0
fence.i
c.subw x14, x15
fence.i
fnmsub.d f20, f17, f17, f17, rup
csrrs x19, fflags, x0
li x13, -7669230845507572433
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x17, dscratch1, x13
fcvt.d.l f15, x20, rtz
csrrs x18, fflags, x0
fclass.d x16, f19
csrrs x18, fflags, x0
fle.s x13, f20, f18
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x19, x17
c.ebreak
c.li x16, -24
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x13, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x19, x18
fltq.s x16, f19, f13
csrrs x14, fflags, x0
li x17, 10
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrc x20, mcause, x17
mulh x16, x14, x13
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 1(x8)
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x15, x15
fmax.s f13, f16, f16
csrrs x16, fflags, x0
fsgnjx.d f18, f16, f18
csrrs x19, fflags, x0
froundnx.s f20, f15, dyn
csrrs x19, fflags, x0
remw x20, x17, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
andi x16, x14, -1207
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 8(x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x14, rup
csrrs x16, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x12)
li x15, -4649003560133536940
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x13, dpc, x15
c.add x20, x18
fcvt.s.d f13, f17, dyn
csrrs x19, fflags, x0
li x10, 2415919032
sw x13, 4(x10)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x9)
c.ebreak
div x14, x15, x14
fence.i
fcvt.d.l f14, x19, rdn
csrrs x14, fflags, x0
fminm.d f19, f13, f16
csrrs x17, fflags, x0
fli.d f18, 2.0
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 28
divuw x17, x14, x18
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
sraw x17, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f13, f17, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x13, f19, f18
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x19
c.addiw x19, 25
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x16, x14, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sll x19, x20, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x17, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
srl x13, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.w.x f18, x15
csrrs x14, fflags, x0
c.nop
fsgnjx.d f18, f13, f13
csrrs x17, fflags, x0
mulhsu x15, x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f17, f19, f14
csrrs x14, fflags, x0
fsub.d f17, f16, f17, dyn
csrrs x20, fflags, x0
fmv.x.w x16, f19
csrrs x14, fflags, x0
fence.i
fence.i
flt.s x15, f14, f16
csrrs x15, fflags, x0
divu x14, x14, x13
addi x17, x16, 1211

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