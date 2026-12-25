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
li x13, 0x20a43a240fa0a311
li x14, 0xd5f8388daba2d1
li x15, 0xb8668c1a06028b54
li x16, 0x52d1647818bf5cc3
li x17, 0xddfcde4818e16b1b
li x18, 0xf899a94a8316fe2b
li x19, 0xb3b8ac99973645ae
li x20, 0x9f8f667d95b54696
li x8, 0x5c3f2305cb8368b1
fmv.d.x f13, x8
li x8, 0xd6e3f9290c8aa495
fmv.d.x f14, x8
li x8, 0x7aaeaf395157afd2
fmv.d.x f15, x8
li x8, 0x8abb5a6fdb8381f8
fmv.d.x f16, x8
li x8, 0xc270a2af41de41cd
fmv.d.x f17, x8
li x8, 0x836383c0d8122c29
fmv.d.x f18, x8
li x8, 0x15f8a485411a1f1a
fmv.d.x f19, x8
li x8, 0x6e802916dd6db60f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7d2fadd7c0870eb8
sd x10, 0(x9)
li x10, 0xab790f4cee9a2d2e
sd x10, 8(x9)
li x10, 0x25f0766b0ea5be10
sd x10, 16(x9)
li x10, 0xc4bf6deb4f002be
sd x10, 24(x9)
li x10, 0x824bde75eee7345f
sd x10, 32(x9)
li x10, 0x1e456305a6586251
sd x10, 40(x9)
li x10, 0xb610a5ed6c506964
sd x10, 48(x9)
li x10, 0xcc0d3980f79b6d41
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
sraiw x17, x17, 28
mulh x16, x19, x17
fle.d x14, f19, f15
csrrs x18, fflags, x0
mulw x14, x13, x15
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x8)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x18, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
and x20, x18, x14
li x15, 564530968267296659
csrrw x17, time, x15
xori x16, x16, 500
remu x13, x16, x18
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrci x20, mscratch, 14
or x13, x20, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x19, x19, x15
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 16(x10)
xori x18, x15, -980
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
slt x16, x20, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 26
c.or x13, x14
fence.i
fmaxm.d f19, f19, f20
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x20, x14, x13
feq.s x15, f16, f16
csrrs x20, fflags, x0
remw x19, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f20, f17, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulh x20, x19, x16
fcvt.lu.d x13, f13, rdn
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x14, x19, x20
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 8(x11)
csrrs x14, fflags, x0
li x9, 2415919056
c.sw x14, 0(x9)
fmaxm.s f20, f14, f15
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x14
fadd.s f16, f15, f16, rdn
csrrs x18, fflags, x0
fmaxm.s f17, f20, f14
csrrs x20, fflags, x0
remu x18, x19, x19
fence.i
fsgnjx.s f19, f19, f20
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x16, dyn
csrrs x16, fflags, x0
fcvt.s.wu f16, x19, dyn
csrrs x20, fflags, x0
fence.i
c.subw x15, x15
slli x13, x15, 19
li x10, 2415919044
fld f15, 16(x10)
csrrs x20, fflags, x0
mul x20, x17, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x16, x16
sltu x16, x15, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
csrrwi x15, dcsr, 16
srlw x13, x18, x14
fnmadd.d f14, f20, f20, f17, rmm
csrrs x16, fflags, x0
fence.i
remuw x15, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
rem x15, x17, x16
fmv.x.d x14, f15
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x15
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f16, f19, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x15, 0x5
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 7(x11)
fence.i
c.sub x15, x13
c.addi x14, 1
fminm.s f18, f18, f15
csrrs x13, fflags, x0
fsgnj.d f13, f20, f15
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, rup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
sltiu x16, x18, 838
feq.s x13, f15, f20
csrrs x14, fflags, x0
fmin.s f20, f17, f14
csrrs x19, fflags, x0
fminm.d f16, f15, f20
csrrs x17, fflags, x0
sll x13, x15, x16
fcvt.w.d x14, f16, rne
csrrs x15, fflags, x0
c.addw x14, x15
fmv.x.d x17, f13
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fcvt.d.s f15, f19
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f13, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032
c.ld x15, 0(x12)
c.lui x13, 0xffff5
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
xori x14, x20, -553
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x19, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, rne
csrrs x16, fflags, x0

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