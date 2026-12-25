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
li x13, 0xf3973788931793ab
li x14, 0x408f0eef2482669a
li x15, 0x604db237e460f6e3
li x16, 0x2f9eac92b84392c3
li x17, 0x501f57cd3a109aaa
li x18, 0x7e256a8cbecf239d
li x19, 0xc8f99a54b75796b8
li x20, 0xa6c38ee2de02e67d
li x8, 0xb529bf9320520cf5
fmv.d.x f13, x8
li x8, 0x5371edf3dd988285
fmv.d.x f14, x8
li x8, 0x74c890459c2b6102
fmv.d.x f15, x8
li x8, 0x1afcb629a4bc4af4
fmv.d.x f16, x8
li x8, 0x7057a234327b98de
fmv.d.x f17, x8
li x8, 0x1b4fbbca0acfa815
fmv.d.x f18, x8
li x8, 0x4b9dbeca42699139
fmv.d.x f19, x8
li x8, 0x39174de6336a05d9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7ebdd55df9dd8d5c
sd x10, 0(x9)
li x10, 0xb66dfc7c4406de0c
sd x10, 8(x9)
li x10, 0xd835a1155eef9b9c
sd x10, 16(x9)
li x10, 0xf66d293f21f0cb86
sd x10, 24(x9)
li x10, 0x2bbfd340605d7bac
sd x10, 32(x9)
li x10, 0x5e7986769c0bc012
sd x10, 40(x9)
li x10, 0x1245480ac010f3b4
sd x10, 48(x9)
li x10, 0x32b24dac464ad9eb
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
fcvt.lu.d x14, f19, rtz
csrrs x20, fflags, x0
fsgnj.s f20, f18, f16
csrrs x14, fflags, x0
c.nop
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 10(x9)
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x18, x20, 37
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 3(x11)
fcvt.s.d f17, f16, rup
csrrs x20, fflags, x0
li x12, 2415919042
lw x19, 0(x12)
sltiu x18, x15, -718
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
feq.s x15, f17, f14
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x16
csrrs x20, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 10(x8)
csrrs x15, fflags, x0
slli x18, x14, 53
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, rtz
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, -23
fence.i
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addi x19, 11
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.s x13, f14, rup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrci x15, dscratch1, 8
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x18, f19, f18
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f13, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x19, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x19
fcvt.d.wu f15, x13
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919054
c.sdsp x18, 16(sp)
fence.i
fmaxm.s f16, f19, f17
csrrs x18, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x19
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
add x18, x15, x17
remu x16, x16, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f16, f15, f14, f17, rdn
csrrs x15, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x14
fence.i
fmaxm.s f20, f17, f18
csrrs x13, fflags, x0
fcvt.d.w f18, x18
csrrs x18, fflags, x0
remuw x15, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.d f18, f18, f20
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.slli x14, 3
fmsub.d f15, f15, f20, f18, rup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x17, x14, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 40
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x17
fence.i
feq.d x17, f20, f17
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x14, 309
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 13(x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x15
div x17, x17, x17
c.nop
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x14, x20
feq.s x14, f20, f18
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x17, x18, 782
csrrsi x18, dpc, 0
fleq.s x16, f15, f16
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x20, f15, f13
csrrs x20, fflags, x0
fcvt.w.s x18, f20, dyn
csrrs x13, fflags, x0
fence iow, or
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 14(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sltu x14, x15, x17
li x11, 2415919068
sw x14, 5(x11)
fsqrt.s f15, f15, dyn
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x16, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 39
fminm.s f18, f15, f14
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x18, 43
fmsub.d f15, f16, f18, f13, dyn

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