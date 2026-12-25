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
li x13, 0x3bc06962c66b81e8
li x14, 0xf631f69ac5795143
li x15, 0x310bc33676e51f0c
li x16, 0xe0f26b6d8d440095
li x17, 0xa3b64fa68fe82aa3
li x18, 0x230902d29b3bd90d
li x19, 0x2ed662fce7ebfff9
li x20, 0xb8c947a316f774b4
li x8, 0xf5b77b90c76aeb0d
fmv.d.x f13, x8
li x8, 0xcc497cc64ce5d722
fmv.d.x f14, x8
li x8, 0x90f700e465df33db
fmv.d.x f15, x8
li x8, 0x1f462c3af7f0782e
fmv.d.x f16, x8
li x8, 0x26521bd27643b14c
fmv.d.x f17, x8
li x8, 0x3bb0d42468def4
fmv.d.x f18, x8
li x8, 0x17406c3b258aa2
fmv.d.x f19, x8
li x8, 0xe9de2c4e26159ebb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc05163984865fe39
sd x10, 0(x9)
li x10, 0x487dedbc107563db
sd x10, 8(x9)
li x10, 0xbf39d81af587fc0
sd x10, 16(x9)
li x10, 0x36558cf187fd21d7
sd x10, 24(x9)
li x10, 0x334441b2d8b773b3
sd x10, 32(x9)
li x10, 0xc3459ad2419f1350
sd x10, 40(x9)
li x10, 0x2df582aa91669eb
sd x10, 48(x9)
li x10, 0xbe81c40e0cab1306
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
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f15, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x13, x14
fence.i
fmul.d f18, f16, f13, rmm
csrrs x16, fflags, x0
fclass.d x17, f19
csrrs x20, fflags, x0
mulhu x14, x13, x14
fmaxm.s f18, f17, f14
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
and x13, x14, x15
c.andi x13, -31
remu x18, x15, x17
fmaxm.d f19, f20, f18
csrrs x14, fflags, x0
fleq.s x15, f18, f20
csrrs x13, fflags, x0
fadd.d f14, f18, f18, dyn
csrrs x20, fflags, x0
fmin.d f13, f13, f20
csrrs x18, fflags, x0
fcvtmod.w.d x19, f15, rtz
csrrs x20, fflags, x0
mulw x16, x13, x17
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fround.s f17, f16, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
divuw x16, x14, x18
c.and x13, x14
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
sra x17, x14, x13
srli x15, x15, 8
fnmadd.d f15, f18, f20, f16, rdn
csrrs x18, fflags, x0
fltq.s x15, f15, f13
csrrs x15, fflags, x0
li x8, 2415919059
c.sw x14, 0(x8)
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x20, x16, x16
li x10, 2415919070
sh x18, 4(x10)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x20, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x11)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 6(x10)
fsgnjx.s f16, f16, f20
csrrs x17, fflags, x0
fdiv.s f14, f18, f20, rne
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
add x13, x13, x14
sraiw x18, x14, 21
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x19
csrrs x16, fflags, x0
li x10, 2415919048
c.sd x14, 8(x10)
fadd.d f15, f13, f17, dyn
csrrs x18, fflags, x0
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f14, f20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -5983699492483975916 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -570088139030295845 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x17, x17
fminm.s f20, f20, f20
csrrs x19, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 11(x11)
fence.i
fround.d f13, f18, dyn
csrrs x17, fflags, x0
fmaxm.d f15, f19, f15
csrrs x13, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 6(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.w f16, x19, rtz
csrrs x14, fflags, x0
flt.s x15, f16, f14
csrrs x17, fflags, x0
fclass.s x18, f20
csrrs x14, fflags, x0
li x8, 2415919062
fsw f16, 2(x8)
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 5657225189551280548 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4199672036866385778 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f18, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.d x18, f17, f16
csrrs x15, fflags, x0
fence.i
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
li x2, 2415919064
c.ldsp x13, 0(sp)
fli.d f13, 0.25
csrrs x13, fflags, x0
li x12, 2415919063
lbu x19, 7(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f15, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhu x15, x18, x19
c.li x13, -25
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 0(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x12)
c.srai x15, 49
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x18
csrrs x14, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 15(x8)
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
remw x19, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup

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