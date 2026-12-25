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
li x13, 0x5c1db662e8cff601
li x14, 0xf1d41c571b55cafb
li x15, 0x7f1186f33b92cc9d
li x16, 0x4acaf604f274424c
li x17, 0x8b97c960e70c070
li x18, 0x345a29823a68d288
li x19, 0x37a58f9ec3589f53
li x20, 0x4d4f6e1dcfe8e2c2
li x8, 0x13640715f8a60a26
fmv.d.x f13, x8
li x8, 0x337c2d20dd5e03a9
fmv.d.x f14, x8
li x8, 0x766a53c1e4008a6f
fmv.d.x f15, x8
li x8, 0x539499a1bb5210b1
fmv.d.x f16, x8
li x8, 0xef91e43cab2dcd1e
fmv.d.x f17, x8
li x8, 0x8e0c9d7bf43a871e
fmv.d.x f18, x8
li x8, 0x13f4cfabf36ea01c
fmv.d.x f19, x8
li x8, 0x50731db527fefc9c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfde7bfe6c01e40ca
sd x10, 0(x9)
li x10, 0x5b9444f2d6712f22
sd x10, 8(x9)
li x10, 0x789ae2379b0a3acf
sd x10, 16(x9)
li x10, 0x117c9b217bdf855f
sd x10, 24(x9)
li x10, 0x7a5af9f6c30f049
sd x10, 32(x9)
li x10, 0x3c747e05b1e00a94
sd x10, 40(x9)
li x10, 0x47b95878e049028b
sd x10, 48(x9)
li x10, 0x9da920272d42d9fd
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
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x16, 59
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x19, x13, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sra x13, x20, x13
fcvt.s.d f17, f16, rmm
csrrs x19, fflags, x0
fcvt.s.wu f18, x18, dyn
csrrs x19, fflags, x0
li x11, 2415919057
sd x13, 16(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.d x18, f19
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x19, x20
li x9, 2415919067
ld x15, 3(x9)
c.sub x14, x13
fli.s f19, 0.625
csrrs x14, fflags, x0
fence.i
fence.i
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.add x15, x15
fence.i
fmv.x.w x20, f13
csrrs x14, fflags, x0
froundnx.s f16, f15, rmm
csrrs x18, fflags, x0
froundnx.s f19, f20, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.s x19, f15, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
fadd.d f15, f13, f19, rup
csrrs x19, fflags, x0
fminm.s f16, f19, f19
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x13, x13
fence.i
sub x15, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
andi x20, x19, -1658
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x18, x20
li x9, 2415919055
c.sw x14, 12(x9)
li x17, 2910275213671513149
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x14, cycle, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
fcvt.s.w f14, x17, dyn
csrrs x14, fflags, x0
fli.s f19, 0x1.0p-4
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x15, x17
remuw x18, x20, x19
lui x18, 65536
li x18, 148
csrrc x15, fcsr, x18
remw x13, x18, x14
fmaxm.s f18, f18, f18
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, -28
sltiu x16, x14, 655
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x16, x17
fmv.w.x f17, x18
csrrs x18, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x20, x15
fsgnjx.d f17, f19, f19
csrrs x18, fflags, x0
fmin.d f15, f15, f16
csrrs x15, fflags, x0
fence.i
fcvtmod.w.d x17, f17, rtz
csrrs x13, fflags, x0
fmax.d f13, f13, f19
csrrs x19, fflags, x0
fminm.d f14, f17, f19
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 4(sp)
c.lui x16, 0xffffb
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
fence.tso
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
froundnx.s f15, f19, dyn
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x19, x14, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x19
csrrs x15, fflags, x0
fmaxm.d f19, f15, f18
csrrs x18, fflags, x0
mul x15, x14, x13
fle.s x15, f13, f18
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x16, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.s f15, f17
csrrs x14, fflags, x0
fence.i
fli.s f14, min
csrrs x18, fflags, x0
remu x14, x19, x18
c.or x15, x13
fsub.d f17, f13, f20, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2399270891 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1152514493 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919045
sd x16, 13(x8)
froundnx.d f13, f16, rne
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, 31
slliw x14, x16, 21
fence iw, i
mulhsu x14, x17, x13
mulhu x18, x15, x15
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16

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