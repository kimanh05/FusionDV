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
li x13, 0x741aae14ed57fc13
li x14, 0x581ab57a20bf3717
li x15, 0x914aadeb41327e92
li x16, 0xbaff71f55a998bbf
li x17, 0xb96a0b9fbb31783f
li x18, 0x6547f33628054e58
li x19, 0x21bb2eb5e87a57fc
li x20, 0x497c3264fc71b348
li x8, 0x5be7de4bfd0656b5
fmv.d.x f13, x8
li x8, 0x83bbf752744abc63
fmv.d.x f14, x8
li x8, 0xe29ba9d16866a5b4
fmv.d.x f15, x8
li x8, 0x950341ba8f64aa9
fmv.d.x f16, x8
li x8, 0x2c99ecd6019ebeb4
fmv.d.x f17, x8
li x8, 0x91434fddc5651ed
fmv.d.x f18, x8
li x8, 0xedb12536f75f8e81
fmv.d.x f19, x8
li x8, 0x95a679e6a8dfee39
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x777e01020bb88756
sd x10, 0(x9)
li x10, 0xcb244aeea7b09d8f
sd x10, 8(x9)
li x10, 0x49177d0b394c47b2
sd x10, 16(x9)
li x10, 0x1b61fd81b411b45b
sd x10, 24(x9)
li x10, 0x2b539772123fb473
sd x10, 32(x9)
li x10, 0x4516e7a2c4240b18
sd x10, 40(x9)
li x10, 0x2f2b812f806dce61
sd x10, 48(x9)
li x10, 0x44841cb936733602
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
fmv.w.x f13, x18
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remuw x18, x17, x18
slt x13, x15, x16
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x17, x17
li x15, -9223372036854775788
csrrc x13, mcause, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2456981525730774755
csrrc x15, mscratch, x15
li x11, 2415919037
lb x16, 5(x11)
csrrwi x17, frm, 29
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x17
c.addi16sp sp, 16
li x18, 0 # SDModel boundary_value: integer boundary operand
slli x14, x18, 16
c.and x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1407844829 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2670240403 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x2, 2415919043
c.sdsp x13, 8(sp)
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x19, x15
fadd.s f13, f13, f15, rdn
csrrs x19, fflags, x0
fmul.d f19, f15, f18, dyn
csrrs x14, fflags, x0
fcvt.l.d x14, f17, rtz
csrrs x17, fflags, x0
fence.i
fnmadd.d f14, f18, f19, f15, rmm
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x20, x18
c.addi16sp sp, 16
fence.i
c.ebreak
remuw x19, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sub x14, x14, x19
fence.i
fcvt.l.d x18, f19, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4349255304505994431 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1461187006663473320 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f15, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f14, f16, dyn
csrrs x15, fflags, x0
fence.i
fence.i
addw x15, x13, x18
fle.s x17, f14, f18
csrrs x15, fflags, x0
fmsub.d f15, f20, f14, f14, rtz
csrrs x18, fflags, x0
li x2, 2415919039
c.sdsp x14, 0(sp)
li x8, 2415919059
ld x17, 0(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x19
fcvt.wu.s x20, f16, rtz
csrrs x15, fflags, x0
fnmadd.s f19, f19, f15, f19, rtz
csrrs x20, fflags, x0
flt.d x18, f16, f16
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f14, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fence irw, iorw
slt x15, x14, x14
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 9(x12)
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srlw x16, x13, x20
fround.s f20, f19, dyn
csrrs x15, fflags, x0
fcvt.s.w f17, x16, rtz
csrrs x17, fflags, x0
fnmadd.d f20, f18, f16, f16, dyn
csrrs x20, fflags, x0
fence o, ow
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x9)
fsgnj.s f15, f20, f18
csrrs x16, fflags, x0
fence.i
csrrci x19, dcsr, 24
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x13, x19, x19
fle.d x13, f13, f17
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f13, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f20, 2.5
csrrs x20, fflags, x0
fmv.w.x f16, x17
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x18, x20, -953
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x18
fnmsub.d f18, f14, f20, f14, dyn
csrrs x18, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
li x2, 2415919055
c.lwsp x20, 0(sp)
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x16, x20
c.slli x18, 48
fcvt.w.d x19, f17, rup
csrrs x16, fflags, x0
flt.d x14, f15, f15
csrrs x15, fflags, x0
li x9, 2415919072
lwu x15, 1(x9)
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 10(x10)
fence.i
fence.i
feq.s x14, f19, f19
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x15, x13, x14
c.ebreak
fcvt.lu.d x16, f16, rup
csrrs x19, fflags, x0
mulhsu x17, x15, x15
li x10, 2415919051
c.sw x14, 4(x10)
c.ebreak
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x13
csrrs x17, fflags, x0
slli x16, x16, 55
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 0(x11)
fminm.s f19, f18, f20
csrrs x14, fflags, x0
mulhsu x20, x15, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x12)
fsgnj.s f20, f20, f20
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup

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