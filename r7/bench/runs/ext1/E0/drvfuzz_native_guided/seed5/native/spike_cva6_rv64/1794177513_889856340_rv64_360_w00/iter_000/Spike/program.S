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
li x13, 0x6944f62c4e4147ee
li x14, 0x67e9a390692c7e23
li x15, 0xf1a60d6caf5b1f95
li x16, 0xfc5dcb338a0f0aa3
li x17, 0xf59c6d044289affb
li x18, 0x1aa0d0221c37b3ae
li x19, 0x2ee5abd4f98b7dfb
li x20, 0x53ce4eb499816ab0
li x8, 0xc2c15bb33ed7f8a0
fmv.d.x f13, x8
li x8, 0x6f0b938d7bec6715
fmv.d.x f14, x8
li x8, 0x62d7a77d07717142
fmv.d.x f15, x8
li x8, 0xf57326c23835a81
fmv.d.x f16, x8
li x8, 0x4dc6599d18c7702d
fmv.d.x f17, x8
li x8, 0xd490ce94f2e2e972
fmv.d.x f18, x8
li x8, 0x7926d7c98d3fdfc8
fmv.d.x f19, x8
li x8, 0xc4cb264fd02b3a7e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5adf5ad31eb8055f
sd x10, 0(x9)
li x10, 0x4257048a71a63e8e
sd x10, 8(x9)
li x10, 0x5babb9ced201f373
sd x10, 16(x9)
li x10, 0xf35b9330d332510f
sd x10, 24(x9)
li x10, 0x1ea585a4c73e49c2
sd x10, 32(x9)
li x10, 0x8565eb4ab996d697
sd x10, 40(x9)
li x10, 0xc404434d936ddacf
sd x10, 48(x9)
li x10, 0xa576fd73b1f0bfb3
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
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x13
srliw x16, x19, 2
li x13, 3359273275918396164
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x15, dpc, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x17
fmsub.s f18, f19, f13, f18, dyn
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, rtz
csrrs x18, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 15(x12)
csrrs x19, fflags, x0
remuw x14, x16, x16
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 13(x9)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x16, x20, x13
fadd.s f16, f14, f19, dyn
csrrs x18, fflags, x0
fcvt.s.lu f18, x14, dyn
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 51
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x20, x19, 18
fmax.s f19, f14, f16
csrrs x15, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 15(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.d f13, f18, f18
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.d.x f13, x14
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x15, dyn
csrrs x18, fflags, x0
fminm.s f18, f18, f13
csrrs x20, fflags, x0
fence.i
flt.d x15, f16, f14
csrrs x15, fflags, x0
fence.tso
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x15
csrrs x17, fflags, x0
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x20, -12
fence.i
fclass.d x16, f19
csrrs x16, fflags, x0
c.sub x14, x14
mulh x15, x15, x15
andi x16, x16, 502
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
srl x20, x13, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x16
fmaxm.d f17, f17, f15
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919066
fsd f13, 13(x8)
csrrs x17, fflags, x0
srli x14, x19, 57
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -2675146893353323129 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 6958840147396883343 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f13, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1124639196
csrrs x19, dcsr, x19
fnmadd.d f14, f18, f18, f18, rne
csrrs x17, fflags, x0
csrrsi x14, dcsr, 9
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x17, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x13, x13
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 16(x8)
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fnmadd.d f16, f14, f16, f15, rdn
csrrs x20, fflags, x0
fli.d f13, 1.5
csrrs x17, fflags, x0
remu x17, x18, x14
li x2, 2415919063
c.ldsp x19, 0(sp)
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x13, x19
add x14, x14, x18
fdiv.s f19, f18, f17, rdn
csrrs x14, fflags, x0
fence.tso
fleq.s x20, f15, f13
csrrs x14, fflags, x0
fmax.s f18, f16, f18
csrrs x16, fflags, x0
fence.tso
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x16, x16
li x10, 2415919067
fsd f18, 7(x10)
csrrs x19, fflags, x0
li x11, 2415919041
c.ld x15, 0(x11)
fmaxm.s f19, f18, f13
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x19
mulhsu x20, x14, x14
mulhu x19, x19, x14
fmin.s f19, f19, f17
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x14, x17
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x14, x13
li x10, 2415919039
lb x13, 8(x10)
feq.s x15, f16, f16
csrrs x13, fflags, x0
divuw x17, x20, x17
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 0(x12)
c.srli x14, 27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0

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