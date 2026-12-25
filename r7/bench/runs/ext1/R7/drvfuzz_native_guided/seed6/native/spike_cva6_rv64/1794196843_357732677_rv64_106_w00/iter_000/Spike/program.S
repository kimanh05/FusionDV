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
li x13, 0x7722147c24822950
li x14, 0x7403637f3ae4b2e8
li x15, 0x424d5d3a9670608f
li x16, 0x38a504cfb64aadd1
li x17, 0xd9b55aae26e41c9d
li x18, 0xda724e24b7fe15d5
li x19, 0xcb32ab1a4a29b580
li x20, 0xb541e219c3d5b2f8
li x8, 0x9889f872ef95b0c0
fmv.d.x f13, x8
li x8, 0xe2b4c7ac58bf9ee7
fmv.d.x f14, x8
li x8, 0x33aff863ae7a0d68
fmv.d.x f15, x8
li x8, 0xbdaf6e2174bed37
fmv.d.x f16, x8
li x8, 0x53671d0d5d297d86
fmv.d.x f17, x8
li x8, 0x5803aaa3bf70e23
fmv.d.x f18, x8
li x8, 0x1405a897f23db568
fmv.d.x f19, x8
li x8, 0x586ab7a13ed329c0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2321a5fdafe36e3a
sd x10, 0(x9)
li x10, 0x7ae09ff33fcd4f2a
sd x10, 8(x9)
li x10, 0x21d4b9875ef35171
sd x10, 16(x9)
li x10, 0xe61be3c5dd240050
sd x10, 24(x9)
li x10, 0xaab97003e6b7b599
sd x10, 32(x9)
li x10, 0x3ba4c99ef4b3aa4
sd x10, 40(x9)
li x10, 0x387873cbe452cbc0
sd x10, 48(x9)
li x10, 0x575cde406675758b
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 14(x8)
flt.s x14, f19, f19
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x20, x18
and x13, x18, x16
xori x17, x18, -637
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x14, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x20, x15, 29
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.tso
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919053
c.ld x15, 8(x8)
fence.tso
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 35
c.lui x18, 0x1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fcvt.d.l f20, x16, rmm
csrrs x15, fflags, x0
fence.i
fli.s f14, 2.0
csrrs x14, fflags, x0
xori x19, x14, -1272
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 44
c.addw x15, x15
c.and x14, x13
fsub.d f16, f17, f17, dyn
csrrs x14, fflags, x0
andi x19, x18, -1867
csrrci x13, dscratch0, 15
rem x14, x17, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
sra x16, x16, x13
fsub.d f13, f13, f18, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919050
ld x19, 16(x8)
fence.i
fclass.s x17, f19
csrrs x17, fflags, x0
sub x16, x19, x20
fnmadd.s f20, f16, f19, f13, dyn
csrrs x15, fflags, x0
fadd.s f14, f15, f15, dyn
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.subw x14, x14
mulhu x13, x16, x17
fcvt.d.s f20, f17
csrrs x16, fflags, x0
li x18, 6412398098149503079
csrrc x16, time, x18
addw x20, x13, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.andi x14, 16
c.ebreak
fmul.d f20, f18, f16, rtz
csrrs x15, fflags, x0
li x16, -753473993756326516
csrrs x17, dscratch0, x16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f16, f13, f13
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919071
c.sd x13, 0(x10)
fcvtmod.w.d x20, f15, rtz
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.tso
fcvt.wu.d x16, f16, rdn
csrrs x20, fflags, x0
divw x18, x18, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fleq.s x20, f18, f13
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x18, x20, x15
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x8)
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 5(x10)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.s x17, f17, f17
csrrs x17, fflags, x0
csrrci x14, time, 11
fence.i
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 15(x12)
c.add x16, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x19, x18
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f13, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f13, f14, f17
csrrs x19, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhu x15, x19, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 11
fence.i
fence.i
srli x15, x16, 2
fleq.d x16, f14, f13
csrrs x15, fflags, x0
fmaxm.s f17, f14, f14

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