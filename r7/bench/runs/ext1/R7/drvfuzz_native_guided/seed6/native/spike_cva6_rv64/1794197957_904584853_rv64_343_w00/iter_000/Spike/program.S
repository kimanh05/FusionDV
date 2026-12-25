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
li x13, 0x7267e3b21bb3e66e
li x14, 0x6dd52e6f23457a22
li x15, 0xa2f8ffecf626a240
li x16, 0x955c5ee85965e260
li x17, 0x1d21ae07a2eeff8d
li x18, 0x14bf9d176ee0bcb7
li x19, 0xb3f08443983b7038
li x20, 0xdb54059b23631754
li x8, 0x8f879c6298017706
fmv.d.x f13, x8
li x8, 0x736e40b59fcda7ac
fmv.d.x f14, x8
li x8, 0xcdf7e415ba7ab3d3
fmv.d.x f15, x8
li x8, 0x6d62599eeac8b084
fmv.d.x f16, x8
li x8, 0xdbe774ed6f83c0e6
fmv.d.x f17, x8
li x8, 0xc4ec3f73cfad2d92
fmv.d.x f18, x8
li x8, 0xc4a6c8a5fcdff616
fmv.d.x f19, x8
li x8, 0x7d9ba82e80aae4b3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb38d536a5d550a81
sd x10, 0(x9)
li x10, 0x81cc3d5cd6709d03
sd x10, 8(x9)
li x10, 0xa803ac12a17999a2
sd x10, 16(x9)
li x10, 0xe29a84c8cdb48f50
sd x10, 24(x9)
li x10, 0x755cbe32ab243620
sd x10, 32(x9)
li x10, 0x204d1fb0e5c937d8
sd x10, 40(x9)
li x10, 0xb3a413ba6a502755
sd x10, 48(x9)
li x10, 0x465ab9d4e963980b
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
sltu x13, x13, x17
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x8)
froundnx.s f14, f17, dyn
csrrs x16, fflags, x0
fcvtmod.w.d x15, f13, rtz
csrrs x15, fflags, x0
rem x19, x14, x19
c.lui x14, 0xb
fmv.x.d x18, f19
csrrs x16, fflags, x0
fmax.d f17, f16, f17
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x18, x13, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
and x16, x20, x13
fmsub.s f15, f13, f18, f17, rtz
csrrs x17, fflags, x0
fsgnj.s f18, f17, f14
csrrs x19, fflags, x0
mulw x14, x16, x18
li x15, 1575964831826893281
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrs x14, mtval2, x15
fence.i
fcvt.w.d x19, f16, rne
csrrs x17, fflags, x0
fence.tso
fmsub.s f14, f15, f18, f18, rmm
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fence.i
feq.s x13, f17, f13
csrrs x19, fflags, x0
remw x19, x16, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x14, x13
fmul.d f19, f15, f20, dyn
csrrs x19, fflags, x0
li x10, 2415919056
c.sw x15, 16(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f18, f13, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f14, f15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
csrrsi x15, mscratch, 10
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x16, x18, x17
mulw x20, x18, x16
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x18, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulw x19, x13, x16
csrrwi x14, time, 29
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x14, x13, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 0(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -8650320040533300898 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -2930540283851260569 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f13, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x19, x16, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 15(x9)
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 6(x12)
csrrs x15, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919036
c.lwsp x17, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.lu.s x13, f18, dyn
csrrs x17, fflags, x0
fleq.d x19, f14, f15
csrrs x18, fflags, x0
fsgnjx.s f14, f13, f20
csrrs x15, fflags, x0
li x11, 2415919032
lbu x18, 5(x11)
c.or x13, x14
divuw x18, x19, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x8, 2415919044
c.sw x15, 0(x8)
li x8, 2415919040
lhu x18, 12(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f17, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 6(x8)
csrrs x19, fflags, x0
li x9, 2415919039
lwu x19, 0(x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
addi x18, x18, 1579
fence.i
fence.i
li x12, 2415919057
c.sd x13, 0(x12)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
slliw x19, x13, 17
fence.i
fence.i
c.slli x14, 19
fmadd.d f17, f18, f19, f14, rdn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919034
c.swsp x20, 4(sp)
remuw x14, x13, x15
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x15, x15
c.or x14, x15
fmadd.s f15, f20, f16, f19, rdn
csrrs x15, fflags, x0
c.li x19, 31
fence.i
feq.d x17, f20, f15
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x20, x14, 1037
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x20
csrrs x16, fflags, x0
addiw x14, x19, 149
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup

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