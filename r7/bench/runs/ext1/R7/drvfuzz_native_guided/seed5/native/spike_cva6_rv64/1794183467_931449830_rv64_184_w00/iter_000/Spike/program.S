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
li x13, 0x356ef1230c03bf8
li x14, 0xcb1c86cf4525d5cc
li x15, 0x80b0c2e796fe5c1d
li x16, 0x60cda8916eb4bba2
li x17, 0x1b678b1ebae0affd
li x18, 0xfdbe35e360de23c0
li x19, 0xedd64ac13584a2ba
li x20, 0x910fb9a4f3ea93db
li x8, 0xfa7136eec6e97fbc
fmv.d.x f13, x8
li x8, 0xc9959d650fcbeced
fmv.d.x f14, x8
li x8, 0x77b89acbcf0655fc
fmv.d.x f15, x8
li x8, 0xccd08dbcc81d1a63
fmv.d.x f16, x8
li x8, 0x5f70d982fe20e548
fmv.d.x f17, x8
li x8, 0xc698e26ee035e917
fmv.d.x f18, x8
li x8, 0xc0a73233856f08dd
fmv.d.x f19, x8
li x8, 0x37bda46859bbf193
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x81ce713c7e49ba53
sd x10, 0(x9)
li x10, 0xc6e0603f3bd46e1e
sd x10, 8(x9)
li x10, 0x26b07cc9bb7691e0
sd x10, 16(x9)
li x10, 0xe8aa03b91f807596
sd x10, 24(x9)
li x10, 0x6e019ed8b09fba2f
sd x10, 32(x9)
li x10, 0xd800abfba562f45
sd x10, 40(x9)
li x10, 0x68c80b63ab20b8ff
sd x10, 48(x9)
li x10, 0xd69ba7e1a80c42ef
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
mulhsu x20, x18, x13
mulhsu x16, x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.wu.s x16, f15, rdn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x13, x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addw x15, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
c.addiw x20, -16
fence.i
fence.i
li x8, 2415919070
c.sw x13, 8(x8)
fsgnjn.d f14, f18, f18
csrrs x18, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919048
c.lwsp x18, 0(sp)
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 2(x9)
li x10, 2415919047
sd x17, 9(x10)
srliw x15, x19, 21
c.li x19, 23
fmaxm.s f16, f17, f15
csrrs x18, fflags, x0
fltq.d x19, f16, f19
csrrs x16, fflags, x0
c.and x14, x15
fence.i
c.slli x16, 8
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.d x17, f15, f14
csrrs x16, fflags, x0
li x9, 2415919072
flw f16, 8(x9)
csrrs x13, fflags, x0
fmsub.d f18, f16, f13, f13, dyn
csrrs x20, fflags, x0
fence.i
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 16(x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x20, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x17
fdiv.s f15, f17, f15, dyn
csrrs x13, fflags, x0
fle.d x15, f15, f15
csrrs x20, fflags, x0
fcvt.lu.d x19, f20, rup
csrrs x20, fflags, x0
li x2, 2415919064
c.sdsp x14, 8(sp)
c.srli x13, 8
c.add x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
divw x16, x13, x15
li x9, 2415919036
lh x15, 13(x9)
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 11(x10)
fence.i
remuw x20, x15, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x20, x19
li x2, 2415919061
c.swsp x19, 4(sp)
mulw x13, x18, x18
flt.s x20, f16, f17
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x18
csrrs x16, fflags, x0
srl x13, x18, x15
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 2(x10)
mul x19, x18, x14
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 16(x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 23
csrrsi x17, dscratch1, 3
csrrwi x19, mcause, 7
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 57
fmax.d f18, f19, f16
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 11
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, dyn
csrrs x14, fflags, x0
rem x20, x14, x18
fnmsub.s f19, f20, f18, f15, rne
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 15(x11)
csrrs x15, fflags, x0
fence.i
li x12, 2415919053
lwu x13, 13(x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 25
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sltu x18, x13, x16
fmv.d.x f13, x17
csrrs x16, fflags, x0
remw x13, x14, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1495087225 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1552152200 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.mv x16, x14
fence iw, irw
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f16, f17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.s f18, f18, f14, f18, rtz
csrrs x18, fflags, x0
fsgnj.d f19, f19, f15
csrrs x19, fflags, x0
fence.i
fmin.s f14, f13, f17
csrrs x13, fflags, x0
csrrsi x16, instret, 7
fround.s f17, f14, rtz
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f15, f17, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.or x13, x14
fence.i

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