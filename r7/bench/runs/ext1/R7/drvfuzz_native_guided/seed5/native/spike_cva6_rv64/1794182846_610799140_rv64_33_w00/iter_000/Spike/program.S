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
li x13, 0xb42e5bdb0d7d796c
li x14, 0x7628054580fdcb0a
li x15, 0xea560d6aac22408
li x16, 0x82580435971202c8
li x17, 0x6039c5e33bc4023c
li x18, 0x49d7560fce6b96fc
li x19, 0xb0c13835b9604e3b
li x20, 0xcd8a53f69105d1ec
li x8, 0x4e7c5bbcf335e926
fmv.d.x f13, x8
li x8, 0xbf3278d60330ba8f
fmv.d.x f14, x8
li x8, 0x198dfca476bc3b9b
fmv.d.x f15, x8
li x8, 0x27d48e63a74b06b8
fmv.d.x f16, x8
li x8, 0xaaea24cfd7c47492
fmv.d.x f17, x8
li x8, 0xd7ebcc3c82afefc9
fmv.d.x f18, x8
li x8, 0xf0d8073bb03077a0
fmv.d.x f19, x8
li x8, 0xf92bef361fd5f1f8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7ce0413b2ded027a
sd x10, 0(x9)
li x10, 0x743cae2add94c473
sd x10, 8(x9)
li x10, 0x62ab09cd8af40344
sd x10, 16(x9)
li x10, 0xe3528ab2872b682a
sd x10, 24(x9)
li x10, 0xda7639ec8d123a2a
sd x10, 32(x9)
li x10, 0x4955c6b7c1b782b0
sd x10, 40(x9)
li x10, 0x2f5991fc2c593f7
sd x10, 48(x9)
li x10, 0xf92eb248072f39f9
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
fnmsub.d f13, f16, f14, f14, rmm
csrrs x14, fflags, x0
mulw x20, x16, x19
fltq.s x17, f17, f17
csrrs x15, fflags, x0
fsgnjx.s f19, f14, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x16, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x14, x18
csrrsi x14, instret, 11
divu x13, x16, x19
fclass.d x13, f20
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x19, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x15, x19
fcvt.wu.d x17, f15, dyn
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 31
fleq.s x15, f17, f19
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 913702125 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1525544547 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
remw x14, x16, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
and x15, x20, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
slli x19, x13, 45
fdiv.s f18, f19, f16, rmm
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919072
lh x20, 14(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
div x20, x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
add x13, x17, x16
fence.i
subw x16, x13, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -15
c.add x20, x14
fli.d f19, 0x1.0p-7
csrrs x18, fflags, x0
fmaxm.s f20, f16, f16
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 1(x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.s x16, f17, dyn
csrrs x13, fflags, x0
li x9, 2415919036
ld x19, 15(x9)
fsqrt.d f14, f14, dyn
csrrs x13, fflags, x0
fence.i
li x19, -1227343451455945244
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x13, time, x19
rem x14, x18, x15
fminm.s f17, f19, f19
csrrs x16, fflags, x0
fnmadd.d f18, f14, f18, f16, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
slliw x14, x17, 25
fli.s f15, 32768.0
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fmax.d f15, f19, f16
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x13, x13
li x19, 0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x20, frm, x19
li x20, -6994354442578031556
csrrw x14, cycle, x20
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x20, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x19, x19
li x11, 2415919062
c.sd x15, 16(x11)
froundnx.d f20, f20, rne
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 23
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x15, 20
fcvt.s.l f17, x16, rmm
csrrs x18, fflags, x0
fence.i
fence.i
froundnx.s f20, f16, dyn
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x13, x15, x16
fmv.w.x f17, x20
csrrs x19, fflags, x0
andi x17, x14, -1628
fsqrt.s f20, f20, rmm
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -3387634112084227921 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1599878388561719099 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f18, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x8)
lui x14, 921600
c.slli x20, 20
fence.i
li x2, 2415919061
c.lwsp x16, 12(sp)
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f19, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhu x16, x13, x19
flt.s x17, f16, f14
csrrs x19, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 25
fence.i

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