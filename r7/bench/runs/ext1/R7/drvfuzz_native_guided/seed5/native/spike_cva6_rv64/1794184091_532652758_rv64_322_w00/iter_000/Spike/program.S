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
li x13, 0xabf348f57bdbbc30
li x14, 0xf90c20a8a5a21986
li x15, 0x4227431119495ca6
li x16, 0xd4e6479dde1f618e
li x17, 0x73288d6e5400b602
li x18, 0x2a970e5c43989d21
li x19, 0x4204ee33735b54ba
li x20, 0x912a0bc8e91b872d
li x8, 0x6043b7b64edb46ae
fmv.d.x f13, x8
li x8, 0x3aee4a94a5487fc2
fmv.d.x f14, x8
li x8, 0xed477627332c4ccd
fmv.d.x f15, x8
li x8, 0x2cfbec39713e38d6
fmv.d.x f16, x8
li x8, 0x8216e2912edb1f06
fmv.d.x f17, x8
li x8, 0xcb7f03f2c1c4e95f
fmv.d.x f18, x8
li x8, 0xa5c991acff4c1d74
fmv.d.x f19, x8
li x8, 0xc10b878f3f3b55c8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x47d851040987ce22
sd x10, 0(x9)
li x10, 0x6573ee584f7594a1
sd x10, 8(x9)
li x10, 0xcbc6cf89ccdf2199
sd x10, 16(x9)
li x10, 0x41a3ea44d9cef95a
sd x10, 24(x9)
li x10, 0x8c8ce74150b8f70
sd x10, 32(x9)
li x10, 0xc9ccda7bc212364d
sd x10, 40(x9)
li x10, 0xb6408eb19da361ba
sd x10, 48(x9)
li x10, 0xaa46fe077359999e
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
fdiv.d f17, f17, f14, rne
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.s f14, f19, f13, rmm
csrrs x13, fflags, x0
mulw x19, x19, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 16(sp)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x11)
c.srli x15, 24
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f20, f17, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
addiw x20, x15, 766
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 52
feq.d x18, f19, f17
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 8(sp)
ori x13, x15, 1728
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x16, x13, 1
fltq.s x17, f19, f13
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, rup
csrrs x20, fflags, x0
divuw x17, x17, x19
fnmsub.d f19, f15, f18, f13, dyn
csrrs x16, fflags, x0
fence.i
slli x19, x16, 3
slt x18, x16, x18
csrrci x14, time, 3
fsgnjx.d f19, f17, f15
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhu x15, x16, x14
and x17, x16, x17
li x9, 2415919063
fld f18, 0(x9)
csrrs x17, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x9)
li x20, -6209933728977656203
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x15, cycle, x20
addw x19, x13, x16
fltq.d x16, f16, f14
csrrs x20, fflags, x0
fminm.d f15, f18, f15
csrrs x20, fflags, x0
fence.i
fence.i
slti x18, x18, 1328
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x19, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.slli x15, 12
fence.i
c.srli x15, 13
c.addi x17, 23
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
srai x17, x19, 1
fence.i
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
slli x20, x14, 54
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 16(sp)
c.andi x15, -32
fence.i
rem x14, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulh x18, x19, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x17, x16, x15
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 8(sp)
fence iow, orw
fnmsub.d f18, f17, f17, f18, rmm
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, dyn
csrrs x13, fflags, x0
fle.s x15, f18, f18
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x14, x20
fclass.s x15, f19
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
mulh x17, x16, x14
csrrwi x18, dscratch1, 12
fle.d x18, f17, f18
csrrs x15, fflags, x0
fmv.w.x f17, x16
csrrs x16, fflags, x0
fsub.s f18, f15, f13, rtz
csrrs x14, fflags, x0
remuw x20, x16, x19
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f15, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x15, x15
fence.i
li x2, 2415919067
c.lwsp x20, 4(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 339755378 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 908540533 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f13, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.d f20, f18, f18, f18, rne
csrrs x14, fflags, x0
fence.i
li x2, 2415919034
c.ldsp x20, 16(sp)
sub x14, x16, x17
fround.d f20, f13, dyn
csrrs x20, fflags, x0
sll x14, x13, x14
fnmsub.d f18, f19, f19, f18, rup
csrrs x20, fflags, x0
li x12, 2415919032
fsw f18, 8(x12)
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x17
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x20, 1814
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f14, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
fcvt.s.l f20, x18, dyn
csrrs x14, fflags, x0
addw x15, x17, x19
li x18, 7808153985485037720
csrrw x19, dscratch0, x18
fli.d f20, 3.0
csrrs x16, fflags, x0
c.addw x13, x13
fltq.d x16, f13, f17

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