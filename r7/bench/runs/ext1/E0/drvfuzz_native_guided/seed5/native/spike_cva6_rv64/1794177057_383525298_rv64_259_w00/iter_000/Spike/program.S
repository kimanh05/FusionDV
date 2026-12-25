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
li x13, 0xeaa9a14243dcefd8
li x14, 0x276a0d6e5f78aa37
li x15, 0x738cff5c39e6a63d
li x16, 0x406dbf01789a8ba
li x17, 0xd0e62cad56a28b65
li x18, 0x8b5a9080d6457a59
li x19, 0x5d179c33edc6eed
li x20, 0xe11cac3c31e354ad
li x8, 0x6b02fda0ad46c307
fmv.d.x f13, x8
li x8, 0x516c2a9576e10409
fmv.d.x f14, x8
li x8, 0xbcc7b2d64a706fff
fmv.d.x f15, x8
li x8, 0x3e32b655d618af7e
fmv.d.x f16, x8
li x8, 0xd7f76478e8f24735
fmv.d.x f17, x8
li x8, 0xcdadb0a4373bd502
fmv.d.x f18, x8
li x8, 0x2be25985e59f6778
fmv.d.x f19, x8
li x8, 0x420f2e22b8b049a7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8d9f56409ca3895f
sd x10, 0(x9)
li x10, 0xaa56772a1a54c490
sd x10, 8(x9)
li x10, 0x3f025f67207bf809
sd x10, 16(x9)
li x10, 0xd2679d45a7bef9ed
sd x10, 24(x9)
li x10, 0xfd9c1d9200b6394a
sd x10, 32(x9)
li x10, 0x6624053c3b6ef3f9
sd x10, 40(x9)
li x10, 0xfc327f2f0d60dbff
sd x10, 48(x9)
li x10, 0x9cf4636352fbc3fd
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
flt.d x20, f19, f15
csrrs x18, fflags, x0
fnmadd.s f20, f16, f14, f17, dyn
csrrs x16, fflags, x0
mulhu x14, x14, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
slli x19, x16, 57
fence.i
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 11(x9)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 12(x10)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrsi x17, dscratch1, 11
li x20, 0 # SDModel boundary_value: integer boundary operand
c.add x17, x20
fence.i
li x8, 2415919041
fsd f14, 0(x8)
csrrs x14, fflags, x0
c.ebreak
fmv.w.x f18, x14
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
fcvt.d.l f20, x18, dyn
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x20, x17, 1868
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhu x13, x15, x15
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -20
fence.i
fadd.s f20, f17, f18, dyn
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x20, x18
fence.i
fli.s f14, 1.75
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x20, x20
andi x17, x15, 1739
fmin.d f19, f20, f17
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x18
mul x13, x13, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x12)
fmv.d.x f19, x19
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x10)
fround.d f13, f19, dyn
csrrs x13, fflags, x0
c.ebreak
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 37
c.subw x15, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
fround.s f20, f18, dyn
csrrs x18, fflags, x0
fence.tso
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x13, x20
fcvt.s.l f13, x18, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f14, 32768.0
csrrs x19, fflags, x0
li x17, 1905907302155057536
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x18, dpc, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x20, x13
xori x19, x16, -772
fli.d f14, 2.0
csrrs x13, fflags, x0
li x2, 2415919068
c.swsp x17, 4(sp)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x17
fmax.d f18, f15, f17
csrrs x14, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 8(x9)
c.addi x20, -8
sraiw x17, x20, 26
fmv.x.w x14, f20
csrrs x19, fflags, x0
c.srai x15, 52
fence.i
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.tso
fadd.d f13, f14, f14, dyn
csrrs x18, fflags, x0
fence.i
fcvt.d.wu f19, x20
csrrs x16, fflags, x0
c.xor x14, x15
remw x18, x20, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x18
mulhsu x20, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x19, rup
csrrs x18, fflags, x0
divu x19, x15, x13
divuw x19, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 15(x12)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
srliw x16, x18, 17
feq.s x16, f17, f14
csrrs x15, fflags, x0
fcvt.w.s x17, f17, rup
csrrs x14, fflags, x0
xori x14, x18, 1723
fle.s x18, f17, f15
csrrs x16, fflags, x0
mulw x17, x15, x20
fcvt.s.w f13, x16, dyn
csrrs x13, fflags, x0
fli.d f18, 0x1.0p-8
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 0(x11)
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x13
csrrs x13, fflags, x0
li x12, 2415919047
sw x16, 5(x12)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f17, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access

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