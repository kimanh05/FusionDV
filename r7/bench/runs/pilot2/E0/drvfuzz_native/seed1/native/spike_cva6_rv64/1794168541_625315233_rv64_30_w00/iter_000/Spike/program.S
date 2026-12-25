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
li x13, 0x7285c16ffc1907dd
li x14, 0xf0e7d7f40d72f94
li x15, 0xfcf0bbe14ce36af4
li x16, 0x8d9e8454b581a54c
li x17, 0x92fe07dd986ed7e7
li x18, 0x4fda36bef984fe84
li x19, 0x786fb884e8142c69
li x20, 0xbca1a8c0b04212ac
li x8, 0xcd2eab1ce87bade7
fmv.d.x f13, x8
li x8, 0xd12de4dbe751f90b
fmv.d.x f14, x8
li x8, 0x9c978bdfded590b4
fmv.d.x f15, x8
li x8, 0xd0eb21e629e395a4
fmv.d.x f16, x8
li x8, 0x152188232d5f81b5
fmv.d.x f17, x8
li x8, 0xaf875d88f4294456
fmv.d.x f18, x8
li x8, 0xafffdab7fc00c0fd
fmv.d.x f19, x8
li x8, 0x319e03a6f9b8556a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xaaf7318d2f8697f4
sd x10, 0(x9)
li x10, 0xcbac1cc793ff3163
sd x10, 8(x9)
li x10, 0xf6d6fb7dc098684f
sd x10, 16(x9)
li x10, 0xbfc0d3fa234f66ec
sd x10, 24(x9)
li x10, 0x5fbd2a7ea8f23424
sd x10, 32(x9)
li x10, 0xc905e466f707e528
sd x10, 40(x9)
li x10, 0xda5587a363c7f3d7
sd x10, 48(x9)
li x10, 0xb9be75efa6cdf8b8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.lui x18, 0xfffff
fleq.d x17, f13, f19
csrrs x13, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x10)
c.addi16sp sp, 16
fcvt.w.d x16, f20, rtz
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 21
fence.i
remu x14, x19, x16
mul x19, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f15, f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.wu f16, x15, rtz
csrrs x16, fflags, x0
c.addw x15, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, rdn
csrrs x16, fflags, x0
fnmadd.d f14, f18, f17, f18, rup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x14, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x17, dyn
csrrs x20, fflags, x0
remuw x17, x18, x17
sll x19, x14, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x18, -21
sltiu x17, x17, -1145
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 9(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, dyn
csrrs x16, fflags, x0
slti x20, x16, -47
fli.s f15, 3.0
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x19, x17
fmin.d f17, f13, f19
csrrs x15, fflags, x0
fleq.d x18, f19, f15
csrrs x17, fflags, x0
fmsub.d f19, f14, f18, f15, rdn
csrrs x13, fflags, x0
csrrwi x13, dpc, 6
fltq.s x19, f20, f16
csrrs x17, fflags, x0
sltu x17, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
divu x20, x17, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
c.slli x16, 14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f19, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -5256395962815342431
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrw x16, dscratch1, x19
fcvt.s.wu f16, x13, rdn
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x18, x15
fsgnjn.s f14, f19, f20
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x17, x15
fmv.w.x f20, x13
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
divw x18, x13, x13
fence.i
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 7(x8)
csrrs x18, fflags, x0
sll x18, x17, x18
c.addi x17, -31
fclass.s x18, f13
csrrs x17, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 56
li x11, 2415919053
c.sw x15, 16(x11)
fence.i
fcvt.l.s x15, f16, rup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f16, f17, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.d f14, f15, f17, f15, dyn
csrrs x17, fflags, x0
c.addi x20, -9
c.ebreak
li x2, 2415919032
c.swsp x16, 4(sp)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 4(sp)
li x17, 0 # SDModel boundary_value: integer boundary operand
c.slli x17, 23
sraiw x15, x19, 29
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 13(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.d x16, f16
csrrs x16, fflags, x0
fminm.d f13, f19, f16
csrrs x13, fflags, x0
fmsub.s f15, f15, f18, f15, rup
csrrs x14, fflags, x0
fence.i
srli x13, x15, 42
mulhu x19, x19, x15
feq.d x15, f19, f13
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x14, x16
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 16(x9)
divuw x15, x17, x16
sraiw x16, x18, 10
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x13, x17, 1325
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x13, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
xori x15, x16, -174
fence.i
fcvt.s.l f15, x13, rup
csrrs x17, fflags, x0
fmaxm.s f15, f14, f17
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x18, x16
mulhsu x18, x19, x19
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x13, x13
fcvt.s.d f13, f19, dyn
csrrs x17, fflags, x0
fcvt.d.lu f16, x18, dyn
csrrs x17, fflags, x0
andi x19, x20, -693
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x17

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