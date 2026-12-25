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
li x13, 0x9b05d6ebdd5b17b8
li x14, 0xdc7946a9521d0e33
li x15, 0x6b5bc816a96279a5
li x16, 0x4adda6c9115c9a4e
li x17, 0x6417b1205b142e50
li x18, 0x45e7b42e6adec70e
li x19, 0x416ab6817b13887d
li x20, 0xda1a3709f8ee93c8
li x8, 0x655a34110a8525a5
fmv.d.x f13, x8
li x8, 0xd7d0d54bc50fe9ea
fmv.d.x f14, x8
li x8, 0x86b98d6776879960
fmv.d.x f15, x8
li x8, 0x7a501cd9e1c07f85
fmv.d.x f16, x8
li x8, 0x800049128b0cf1cf
fmv.d.x f17, x8
li x8, 0x405ce99207e9898b
fmv.d.x f18, x8
li x8, 0x232fa38087ab6cc4
fmv.d.x f19, x8
li x8, 0xcea47cd19e52de4e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x771fed78793c68aa
sd x10, 0(x9)
li x10, 0x3706abce7f6203d7
sd x10, 8(x9)
li x10, 0x420a0147b490402
sd x10, 16(x9)
li x10, 0xeb04296da2fdce09
sd x10, 24(x9)
li x10, 0x4fbbc75c62b7341
sd x10, 32(x9)
li x10, 0x2d715782a153b143
sd x10, 40(x9)
li x10, 0x7acf094b096460d0
sd x10, 48(x9)
li x10, 0x58082523aeb72117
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
fence i, i
c.ebreak
fence.i
li x9, 2415919039
c.sd x15, 16(x9)
fence.tso
feq.s x14, f15, f16
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f13, f19, f16
csrrs x15, fflags, x0
fli.s f13, 0x1.0p-3
csrrs x19, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x19, -2
fdiv.d f18, f20, f17, rup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.s f16, f14, f19, f15, rne
csrrs x16, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 10(x9)
rem x16, x16, x13
c.addi x14, 14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
divu x20, x14, x16
fence.i
fround.d f16, f18, rtz
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 2(x8)
fmax.d f20, f16, f19
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f14, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x14, fflags, x19
c.ebreak
li x11, 2415919058
c.sd x14, 8(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
subw x17, x16, x14
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
or x17, x16, x13
divu x15, x16, x20
fcvt.l.s x18, f20, rne
csrrs x17, fflags, x0
froundnx.s f13, f13, rdn
csrrs x18, fflags, x0
fnmadd.s f15, f13, f14, f18, dyn
csrrs x16, fflags, x0
li x12, 2415919070
fsd f14, 15(x12)
csrrs x13, fflags, x0
feq.d x19, f16, f20
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x13
mulh x15, x14, x20
fdiv.d f20, f16, f13, rdn
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
sllw x14, x16, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x18
mulw x18, x18, x19
srli x17, x14, 31
fcvt.l.d x14, f16, rmm
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x15, x13
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x20, x16, x17
fminm.s f16, f14, f17
csrrs x20, fflags, x0
froundnx.s f18, f17, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, rne
csrrs x20, fflags, x0
fcvt.s.w f15, x19, rmm
csrrs x18, fflags, x0
mulw x15, x16, x15
fence.i
csrrci x20, dcsr, 5
srlw x20, x20, x14
li x8, 2415919038
ld x14, 16(x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x20, 49
fence.i
c.srli x13, 29
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x13, x13
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 14(x8)
fence.i
feq.s x13, f18, f16
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x16, x13, -968
li x11, 2415919060
fld f14, 4(x11)
csrrs x19, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 3(x12)
feq.s x18, f13, f18
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
or x17, x20, x20
subw x15, x13, x15
fsub.s f20, f15, f18, dyn
csrrs x18, fflags, x0
c.lui x20, 0x2
fminm.s f17, f13, f14
csrrs x13, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 10(x10)
feq.s x20, f20, f13
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x15, x15, -208
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x17, x18
fsqrt.d f14, f19, rdn
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
and x20, x14, x18
fmv.x.d x19, f19
csrrs x15, fflags, x0
fence.i
fcvt.l.d x20, f17, rtz
csrrs x14, fflags, x0
remu x15, x18, x15
fmaxm.d f15, f15, f20
csrrs x15, fflags, x0
c.and x15, x15
mulhu x15, x16, x19
c.lui x14, 0xffffe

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