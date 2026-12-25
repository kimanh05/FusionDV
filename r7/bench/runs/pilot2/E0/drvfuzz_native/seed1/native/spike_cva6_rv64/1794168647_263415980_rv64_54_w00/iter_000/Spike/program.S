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
li x13, 0x6ae8b4608d8711ed
li x14, 0xde2aac97b3943928
li x15, 0x9d701eafbff6bf72
li x16, 0xdcd89f998a5528ec
li x17, 0xe423b30e3e6dd385
li x18, 0xcdeb47df6965f1cf
li x19, 0xd8ef9c15e269a776
li x20, 0x54705921291f93e7
li x8, 0x3515a3a0177a22f8
fmv.d.x f13, x8
li x8, 0xe6280c2086ac578
fmv.d.x f14, x8
li x8, 0xbfeb168d28484df1
fmv.d.x f15, x8
li x8, 0x76808b6113907c95
fmv.d.x f16, x8
li x8, 0xdcc828e1df26df29
fmv.d.x f17, x8
li x8, 0xc9ae501469d195fc
fmv.d.x f18, x8
li x8, 0x347b9dd36b83cc20
fmv.d.x f19, x8
li x8, 0xc27bd47b6caaa34
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x16bb36e411e71f7f
sd x10, 0(x9)
li x10, 0xe18cb5ba6450a62a
sd x10, 8(x9)
li x10, 0xd3e9d5b338bfacb0
sd x10, 16(x9)
li x10, 0xe55c67030fb2dd5e
sd x10, 24(x9)
li x10, 0x825395b6a0dc0cea
sd x10, 32(x9)
li x10, 0xc5efef5ec4e42036
sd x10, 40(x9)
li x10, 0x8e4681e5642e60ea
sd x10, 48(x9)
li x10, 0xdf1610f6ed95b20e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f14, 0.625
csrrs x15, fflags, x0
fence.i
li x11, 2415919067
sw x15, 12(x11)
fltq.s x17, f19, f20
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sllw x18, x18, x18
fence ir, iorw
fle.d x18, f16, f16
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.d x17, f15, f19
csrrs x16, fflags, x0
c.add x14, x18
fmsub.d f16, f20, f18, f19, rmm
csrrs x13, fflags, x0
li x9, 2415919055
fsw f17, 15(x9)
csrrs x15, fflags, x0
csrrwi x17, fcsr, 5
csrrsi x13, instret, 28
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x19, x17, x15
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.s f19, f16
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x16, x18
flt.s x14, f20, f20
csrrs x15, fflags, x0
li x12, 2415919034
lh x13, 5(x12)
li x2, 2415919071
c.swsp x18, 16(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x15, x18, 22
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fmadd.s f20, f20, f15, f13, dyn
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x16, x16
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f16, f20, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
flt.d x15, f15, f19
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x15, dyn
csrrs x14, fflags, x0
c.or x13, x14
csrrci x15, instret, 18
c.addi x13, -23
fsgnj.s f15, f16, f13
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x13, x18, 11
fnmadd.s f20, f16, f18, f18, dyn
csrrs x20, fflags, x0
c.li x13, -20
li x10, 2415919037
fsw f13, 10(x10)
csrrs x18, fflags, x0
fmaxm.s f20, f14, f17
csrrs x15, fflags, x0
fmaxm.s f13, f16, f13
csrrs x13, fflags, x0
fminm.s f17, f20, f18
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x17, x16
fcvt.l.s x16, f15, rne
csrrs x17, fflags, x0
fence.i
fcvt.l.s x19, f16, rdn
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x13
c.addiw x15, -30
li x9, 2415919035
lb x18, 2(x9)
fleq.s x16, f17, f19
csrrs x14, fflags, x0
sll x13, x15, x20
c.srai x13, 4
fminm.d f19, f13, f15
csrrs x18, fflags, x0
li x9, 2415919059
fld f20, 2(x9)
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919037
sw x15, 0(x9)
mulw x20, x13, x16
fence.i
div x13, x14, x13
c.or x14, x13
remu x13, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.d f19, f16, f18, f14, dyn
csrrs x14, fflags, x0
slt x16, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919048
flw f17, 16(x8)
csrrs x15, fflags, x0
fence.i
remuw x16, x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.s x18, f13, f18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f16, f13, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
andi x20, x14, 486
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, 21
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
srl x13, x19, x15
li x12, 2415919060
sb x14, 9(x12)
fence.i
li x8, 2415919049
lh x18, 16(x8)
fence.i
c.and x13, x13
fli.d f16, 16.0
csrrs x15, fflags, x0
srli x16, x19, 16
fence.i
fmadd.d f17, f17, f13, f17, rmm
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x16, x13, x14
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
c.slli x17, 63
mulhsu x17, x20, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x18, 31
c.lui x17, 0x9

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