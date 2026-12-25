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
li x13, 0x475c216176a988e2
li x14, 0x7e37b6eababf133e
li x15, 0xafea37803c83e7db
li x16, 0xdaa60b4eef40934a
li x17, 0x405e2f0df85d4d60
li x18, 0x5f46fa83218893d1
li x19, 0x728dc9c0f519372
li x20, 0xe5aca2a15a116e47
li x8, 0x53fee16e818a41f
fmv.d.x f13, x8
li x8, 0x9e15c6e461bc8fd5
fmv.d.x f14, x8
li x8, 0x1574127fb14d024e
fmv.d.x f15, x8
li x8, 0x93840d81665cd031
fmv.d.x f16, x8
li x8, 0xaf69a5344b453e5f
fmv.d.x f17, x8
li x8, 0xf93fe0111c6e594a
fmv.d.x f18, x8
li x8, 0x479fd30199a76b26
fmv.d.x f19, x8
li x8, 0xd62fed226ef98195
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1a43c9a9c068e94f
sd x10, 0(x9)
li x10, 0xa6f22f3488e729a4
sd x10, 8(x9)
li x10, 0x722c465241035f23
sd x10, 16(x9)
li x10, 0xe01c1911b6e3042f
sd x10, 24(x9)
li x10, 0x8929152c5bb41114
sd x10, 32(x9)
li x10, 0x97d19b8f5a61617e
sd x10, 40(x9)
li x10, 0x45d72816cd03378f
sd x10, 48(x9)
li x10, 0xcd37d4da44555e98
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
fmadd.s f18, f19, f18, f19, rmm
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x14, x17, x13
mulhsu x15, x17, x20
fence.i
divw x13, x14, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x15
fcvt.l.s x20, f19, rdn
csrrs x14, fflags, x0
slti x17, x19, -2039
fcvt.w.d x13, f16, dyn
csrrs x19, fflags, x0
sra x20, x19, x14
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x17, x13, x20
fltq.d x17, f15, f18
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x18, -11
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x17, x14, 12
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x15, x19, x19
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x14, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x20, mtval, 0
fsgnj.s f17, f14, f19
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x15, f13, f17
csrrs x17, fflags, x0
c.ebreak
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x15, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.s f19, f19
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919068
c.sd x14, 0(x11)
fcvt.s.d f17, f15, rdn
csrrs x20, fflags, x0
feq.d x17, f15, f15
csrrs x18, fflags, x0
fence.i
srlw x16, x14, x19
srlw x15, x19, x15
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x13, x17
remuw x20, x20, x15
fadd.d f20, f17, f19, rmm
csrrs x14, fflags, x0
xori x13, x19, -1770
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x15, -4161792306819960116
csrrs x15, dpc, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 9(x12)
csrrs x19, fflags, x0
fence.i
fsgnjx.s f13, f20, f19
csrrs x14, fflags, x0
csrrsi x20, cycle, 8
fnmsub.d f14, f16, f16, f20, rdn
csrrs x13, fflags, x0
fli.d f14, 0.4375
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fmaxm.d f14, f13, f20
csrrs x14, fflags, x0
fclass.s x13, f16
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x18
fnmadd.d f19, f18, f14, f17, rdn
csrrs x18, fflags, x0
remu x20, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.s f15, f14, rdn
csrrs x17, fflags, x0
c.addi x16, -8
divu x14, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x19, f13, f14
csrrs x14, fflags, x0
div x20, x18, x20
fmul.d f15, f19, f18, rtz
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x16, rup
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f16, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919054
lhu x19, 13(x9)
fence.i
sllw x14, x15, x13
c.srli x13, 61
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x2, 2415919070
c.sdsp x14, 0(sp)
fence.i
froundnx.s f19, f18, rup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x18, x19, 28
c.slli x13, 30
fmsub.s f16, f14, f18, f18, dyn
csrrs x20, fflags, x0
fence orw, o
srai x18, x15, 51
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x14, x16
c.addiw x19, 26
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x13, x14
c.add x16, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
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