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
li x13, 0xcd5b1d75466ed0f
li x14, 0xd7523dbc2049729a
li x15, 0xfb1beb8db9b5b8c6
li x16, 0xfe409773012db2bb
li x17, 0xdc87b407446748e1
li x18, 0xfee88d27b1f5e20a
li x19, 0x58d66a069c803983
li x20, 0x10c3b4de3df97fc0
li x8, 0xc41533b5026e61f9
fmv.d.x f13, x8
li x8, 0x6f5358a9234f30dd
fmv.d.x f14, x8
li x8, 0x8ee0530be357c0ff
fmv.d.x f15, x8
li x8, 0x2e6edcbedddaec57
fmv.d.x f16, x8
li x8, 0xc38c9057bff6067d
fmv.d.x f17, x8
li x8, 0xe2d0a3f7b16be9e5
fmv.d.x f18, x8
li x8, 0x9e62a00973d85419
fmv.d.x f19, x8
li x8, 0xd9d0e5a869c9f44a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x979c289136d208c1
sd x10, 0(x9)
li x10, 0x4c4a652cbfff4b30
sd x10, 8(x9)
li x10, 0x47967b71adce13eb
sd x10, 16(x9)
li x10, 0x1fcffe548e9897e5
sd x10, 24(x9)
li x10, 0xa362644f3cc6221a
sd x10, 32(x9)
li x10, 0x6d3dd2706bf590a8
sd x10, 40(x9)
li x10, 0xdd1675b992166a98
sd x10, 48(x9)
li x10, 0xf32acd2c65a2302a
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
srli x17, x19, 37
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
sra x20, x14, x18
li x12, 2415919036
sh x16, 9(x12)
fcvt.s.wu f16, x17, rtz
csrrs x18, fflags, x0
li x2, 2415919051
c.sdsp x18, 16(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x15, x17, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 8
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addw x13, x13
fence.i
c.and x15, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, rtz
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 8(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x19, x14, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x18, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x17, rtz
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x19, x18
fcvt.s.lu f18, x18, rne
csrrs x19, fflags, x0
fminm.s f14, f20, f18
csrrs x13, fflags, x0
xori x19, x15, 110
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x20, x13
csrrwi x18, mcause, 18
fence.i
fence.i
c.nop
fsqrt.s f18, f19, rup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhu x13, x20, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sra x14, x13, x19
flt.d x19, f19, f18
csrrs x15, fflags, x0
csrrsi x16, mtval2, 31
li x10, 2415919067
fsd f16, 10(x10)
csrrs x15, fflags, x0
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 0(x11)
csrrs x15, fflags, x0
subw x14, x16, x16
fli.s f18, 0x1.0p-15
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f15, f14, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.addw x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 813453894 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x14, x15
li x20, 9097847656654840640
csrrc x15, dpc, x20
fltq.d x19, f18, f13
csrrs x15, fflags, x0
c.subw x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1346093370 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x17, x17
li x10, 2415919055
c.lw x14, 16(x10)
fnmadd.d f19, f20, f14, f13, rmm
csrrs x13, fflags, x0
mulw x18, x20, x18
c.addiw x17, 16
c.nop
c.mv x14, x14
csrrwi x16, fcsr, 1
feq.d x16, f18, f20
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x20, x18, x17
li x2, 2415919055
c.lwsp x18, 4(sp)
divw x14, x17, x18
fltq.d x20, f14, f19
csrrs x19, fflags, x0
xor x14, x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x14, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 25
fsub.d f15, f19, f16, rne
csrrs x15, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x14, x19
fcvt.l.d x17, f19, dyn
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x14, 22
fltq.s x16, f20, f13
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sraw x16, x20, x13
fence.i
c.slli x20, 44
c.nop
fence.i
add x17, x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f17, f15, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.s f15, f15, rmm
csrrs x20, fflags, x0
c.slli x18, 29
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -5117806026384730418 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 7264338454861556422 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 4(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x14, x13, x15
fmv.x.d x18, f16
csrrs x14, fflags, x0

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