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
li x13, 0x1b8c122c56bf1225
li x14, 0xc604f693b7d5b5f3
li x15, 0x95c71cef03ab91f8
li x16, 0x25ce80fa85cf3900
li x17, 0x23376830e28ff41e
li x18, 0xd3e6eb48f1e8bcfd
li x19, 0x841b92e9709ffa00
li x20, 0x9504760a2621d0c8
li x8, 0x652d7d2bc3e4f303
fmv.d.x f13, x8
li x8, 0xf80b79b0733f4711
fmv.d.x f14, x8
li x8, 0xae786a68f741286d
fmv.d.x f15, x8
li x8, 0x77b243710021fb21
fmv.d.x f16, x8
li x8, 0x2d7e79cc13308252
fmv.d.x f17, x8
li x8, 0xa5a6202c1804c187
fmv.d.x f18, x8
li x8, 0xd3120fdb639d3661
fmv.d.x f19, x8
li x8, 0x8cdeed99408504dd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9f1cf35ff4edc983
sd x10, 0(x9)
li x10, 0x2d4be9c025c03c20
sd x10, 8(x9)
li x10, 0xe97e039ea6e290ea
sd x10, 16(x9)
li x10, 0xa392f717496f492d
sd x10, 24(x9)
li x10, 0xfb57a5ae44357b64
sd x10, 32(x9)
li x10, 0x6603134d1807242a
sd x10, 40(x9)
li x10, 0x7ced2d53a421b51f
sd x10, 48(x9)
li x10, 0x98e60df3ed06ccc9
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
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x19, x18
c.srai x13, 4
c.nop
slti x18, x20, -1630
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f15, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.s f16, f16, f16, rne
csrrs x17, fflags, x0
div x13, x15, x20
rem x16, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 11(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
fnmadd.d f14, f14, f15, f13, dyn
csrrs x16, fflags, x0
sll x19, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f19, f13, f15
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x18
fle.s x13, f20, f18
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addw x13, x20, x16
li x8, 2415919072
fld f14, 2(x8)
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x16, x18, 4
mulh x19, x18, x17
fclass.s x13, f20
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x13
csrrwi x20, instret, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x16, x17, x20
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
xor x20, x14, x18
sraiw x13, x17, 6
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x17, x15, x20
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919048
c.lwsp x18, 0(sp)
xor x19, x19, x19
fence.i
fence.i
rem x14, x15, x14
fsgnjx.d f16, f17, f17
csrrs x16, fflags, x0
c.ebreak
c.srai x15, 51
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x15, x14, x19
froundnx.d f13, f15, rtz
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x20
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 15(x9)
csrrs x19, fflags, x0
fsub.d f20, f17, f17, rdn
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 0(x12)
fleq.s x14, f18, f13
csrrs x16, fflags, x0
c.ebreak
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x17, x15
rem x15, x19, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, dyn
csrrs x13, fflags, x0
fcvt.s.l f19, x20, rdn
csrrs x17, fflags, x0
li x9, 2415919064
c.lw x15, 16(x9)
fcvt.s.l f19, x18, rmm
csrrs x19, fflags, x0
c.addw x15, x14
fclass.d x16, f14
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033
fld f16, 3(x12)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f18, x19, dyn
csrrs x16, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x11)
sltu x20, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919064
lh x14, 16(x9)
li x9, 2415919068
fsw f19, 11(x9)
csrrs x20, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x13
csrrs x15, fflags, x0
fli.s f15, 0.75
csrrs x13, fflags, x0
fmsub.s f15, f15, f17, f18, dyn
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x14
c.or x14, x14
fmin.s f15, f15, f16
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.s f13, f15, f14, f14, rtz
csrrs x19, fflags, x0
subw x16, x15, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup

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