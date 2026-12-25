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
li x13, 0x5bb32d0c9644940
li x14, 0x5a4b366a871b9268
li x15, 0x6ca40b4a960cd2de
li x16, 0x2a405d35513cb2a4
li x17, 0xe5632254280ce93
li x18, 0x2cafc0f486f9c393
li x19, 0x1eaf35c236cef1ec
li x20, 0xc818af5897e01017
li x8, 0x259bf31485b5f517
fmv.d.x f13, x8
li x8, 0x4e3e7d31e8349e23
fmv.d.x f14, x8
li x8, 0x899ba430e82f1067
fmv.d.x f15, x8
li x8, 0xe12db4b7404550af
fmv.d.x f16, x8
li x8, 0x7e3c681a6f5d4f0
fmv.d.x f17, x8
li x8, 0x26187c6cb74c7289
fmv.d.x f18, x8
li x8, 0xe27788a6a2f7d6e8
fmv.d.x f19, x8
li x8, 0x1c8f4c837bfebde6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x839792ac2cb4967d
sd x10, 0(x9)
li x10, 0xc796c4ced8f616e9
sd x10, 8(x9)
li x10, 0x4eae425fd7140e60
sd x10, 16(x9)
li x10, 0x7f66654d78b4c516
sd x10, 24(x9)
li x10, 0xe14a049bbbe4737
sd x10, 32(x9)
li x10, 0xb82de062946336df
sd x10, 40(x9)
li x10, 0x9f5c4872a5d913ab
sd x10, 48(x9)
li x10, 0xe80b44a1ada975b2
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
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 15(x9)
fround.d f15, f16, rup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x17, rtz
csrrs x18, fflags, x0
fmadd.s f16, f19, f18, f14, rne
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srl x17, x14, x19
fence.i
fence.i
c.addw x13, x14
fence.i
c.or x13, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 0(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrci x17, mtval2, 14
fcvt.s.w f15, x14, rup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x15, rmm
csrrs x13, fflags, x0
mulh x18, x16, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x20, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x14, x18, x14
li x11, 2415919071
lh x16, 0(x11)
fleq.d x19, f18, f13
csrrs x15, fflags, x0
divuw x16, x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 16(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f20, f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhu x19, x14, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
mulw x19, x17, x18
sllw x13, x19, x18
li x11, 2415919051
lw x18, 3(x11)
li x11, 2415919069
lbu x17, 13(x11)
fmaxm.d f20, f19, f14
csrrs x18, fflags, x0
and x19, x17, x17
fleq.d x14, f15, f20
csrrs x20, fflags, x0
fcvt.l.s x18, f18, dyn
csrrs x16, fflags, x0
fnmsub.d f13, f13, f13, f13, rdn
csrrs x19, fflags, x0
fmsub.s f19, f13, f14, f17, dyn
csrrs x18, fflags, x0
fmv.x.d x14, f15
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x20
fence.i
feq.d x14, f16, f19
csrrs x20, fflags, x0
fence.i
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
slli x20, x18, 30
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x20, x15
mulhu x14, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.d f13, f17, f15, f19, dyn
csrrs x14, fflags, x0
fence.i
fmax.s f17, f13, f16
csrrs x20, fflags, x0
xor x15, x18, x18
rem x18, x17, x16
li x20, 1090561496
csrrw x20, dcsr, x20
lui x14, 241664
fence.i
remuw x20, x16, x18
fnmsub.d f16, f17, f19, f19, rdn
csrrs x20, fflags, x0
fmaxm.d f19, f17, f19
csrrs x14, fflags, x0
remw x20, x13, x17
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fnmadd.s f18, f15, f14, f18, rdn
csrrs x14, fflags, x0
li x2, 2415919058
c.ldsp x15, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f16, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 3(x8)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x13, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x13, x18, x13
fmax.s f17, f15, f16
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x10, 2415919064
c.sd x14, 16(x10)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
fminm.s f13, f18, f20
csrrs x14, fflags, x0
li x9, 2415919060
c.lw x14, 16(x9)
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fround.s f20, f16, rdn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.d f15, f18, f17
csrrs x20, fflags, x0
fence.i
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
and x17, x16, x20
c.lui x15, 0xfffe3
c.lui x13, 0xffffd
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f13, f18, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.s f20, f19, f18, f20, rdn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.d f15, f18, f17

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