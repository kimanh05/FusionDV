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
li x13, 0xe1d51fb1105b30f0
li x14, 0x7ee78ddb2c4f70a9
li x15, 0x72ba89780d4578f4
li x16, 0x9bed303ab80c1a67
li x17, 0x9e2192f752e941b5
li x18, 0xf0888fccb7be7570
li x19, 0x8e0f02dc5f8343db
li x20, 0x312c0b1cc5c6111b
li x8, 0x8401be1233d91175
fmv.d.x f13, x8
li x8, 0xe349d0fbe0cc7e08
fmv.d.x f14, x8
li x8, 0x8f68d99b61eef06b
fmv.d.x f15, x8
li x8, 0x6e22a0f4de753011
fmv.d.x f16, x8
li x8, 0x829305a4b5bd025e
fmv.d.x f17, x8
li x8, 0x65137c85d7f54059
fmv.d.x f18, x8
li x8, 0xfcd4b2acf78aaa95
fmv.d.x f19, x8
li x8, 0x11fceb81e253d63a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1ebc22d00be4f537
sd x10, 0(x9)
li x10, 0x9c17f9effeecdf36
sd x10, 8(x9)
li x10, 0x37d6de8a1b361103
sd x10, 16(x9)
li x10, 0xef69e5aa7db9ab13
sd x10, 24(x9)
li x10, 0x3c208fc22f102be4
sd x10, 32(x9)
li x10, 0x6a655e960693dea7
sd x10, 40(x9)
li x10, 0x41798fdb0c5183b8
sd x10, 48(x9)
li x10, 0xb2804d1ff806f322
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
fence.i
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 4(x12)
csrrs x20, fflags, x0
fence.i
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x18, x17
divu x17, x20, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, 1913
mulhu x16, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2674398042 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 11(x11)
csrrci x16, dscratch1, 28
c.sub x14, x15
c.addiw x14, -16
mul x19, x19, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 97015433 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3682535373 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f16, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x20, mtval2, 31
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.s f20, f18, dyn
csrrs x20, fflags, x0
fmadd.s f14, f20, f20, f14, rup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
srlw x19, x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f15, f13, f15, f20, rup
csrrs x13, fflags, x0
sll x20, x17, x19
li x2, 2415919061
c.swsp x18, 0(sp)
ori x13, x15, 615
mulw x19, x20, x14
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 7(x12)
csrrs x20, fflags, x0
c.addi x18, -29
fltq.d x13, f17, f17
csrrs x14, fflags, x0
divu x13, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f13, f16, f20, rup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919035
fld f16, 7(x12)
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -5723017517953062944 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8761057787606811920 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f19, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919054
c.ldsp x17, 16(sp)
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x14
li x12, 2415919060
c.ld x15, 16(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x17, x13, -771
fmul.d f20, f18, f13, rup
csrrs x15, fflags, x0
li x16, 6427001199105929929
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x13, instret, x16
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x19, x13, x16
fmsub.d f20, f19, f14, f14, rtz
csrrs x15, fflags, x0
fence.i
mulh x18, x16, x19
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 5(x11)
fle.s x19, f20, f20
csrrs x14, fflags, x0
froundnx.d f15, f16, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.w f14, x18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x19, 884736
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addi x14, x20, -1508
fcvt.l.s x13, f18, rdn
csrrs x13, fflags, x0
sub x16, x19, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
lui x14, 307200
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f17, f15, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 49
fence.i
mul x17, x19, x17
fminm.s f19, f15, f13
csrrs x19, fflags, x0
csrrwi x14, cycle, 16
flt.d x18, f16, f20
csrrs x15, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
addi x16, x16, -825
fcvt.d.lu f19, x17, rup
csrrs x13, fflags, x0
li x2, 2415919052
c.ldsp x18, 0(sp)
li x2, 2415919040
c.swsp x16, 0(sp)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, -13
fltq.s x19, f14, f16
csrrs x18, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 13(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 732051268 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2160995500 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1123008323588574849
csrrs x16, mtval, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x13, dyn
csrrs x14, fflags, x0
fnmadd.d f16, f16, f19, f19, rne
csrrs x16, fflags, x0
rem x19, x15, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x15, -17
mul x19, x13, x19
fli.d f13, 8.0
csrrs x18, fflags, x0
fcvt.d.w f20, x13
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup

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