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
li x13, 0xe46a66456978f8cc
li x14, 0xa5d2ec46fb6aefd5
li x15, 0xe1e8a8fe2839e4cf
li x16, 0x14403a394e51fbe9
li x17, 0xd6df02a9d13cb630
li x18, 0xad799618ef4ae605
li x19, 0xf0e58cba3a9ac055
li x20, 0xa68cc4a3fc26aa96
li x8, 0x3bf04cb0f49f04e2
fmv.d.x f13, x8
li x8, 0x121204ac9eadc91
fmv.d.x f14, x8
li x8, 0x9177b81aa6904678
fmv.d.x f15, x8
li x8, 0x8124325600e81b77
fmv.d.x f16, x8
li x8, 0x12754b449be7c8dc
fmv.d.x f17, x8
li x8, 0x35ed74af2b55b590
fmv.d.x f18, x8
li x8, 0x5174ece4ebc02b12
fmv.d.x f19, x8
li x8, 0xbd7fb9c9785ea5da
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x132bb9f921e542e1
sd x10, 0(x9)
li x10, 0x7e05a2dde1f244d5
sd x10, 8(x9)
li x10, 0x598968c243fe0f40
sd x10, 16(x9)
li x10, 0x41af5b85236d5cba
sd x10, 24(x9)
li x10, 0xadb3f14a67722ed7
sd x10, 32(x9)
li x10, 0xbe386624bc2d4dc0
sd x10, 40(x9)
li x10, 0xbf928da18cb1cd2f
sd x10, 48(x9)
li x10, 0x55aebd9f1108c160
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
fclass.d x20, f13
csrrs x18, fflags, x0
feq.d x18, f17, f15
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srlw x20, x16, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x17, x18, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x19, dyn
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, rmm
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x13, x16
div x15, x18, x14
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 7(x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x16, x14
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x14, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.l.s x17, f14, rup
csrrs x20, fflags, x0
divw x20, x19, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 552961215 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1779093806 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x19, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 8(sp)
fltq.s x20, f13, f16
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f13, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
slt x14, x19, x19
froundnx.s f15, f20, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f15, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addiw x14, 17
fence.i
li x9, 2415919065
lbu x19, 1(x9)
fmax.s f14, f14, f17
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
c.nop
mulh x19, x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
addi x17, x17, -1513
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x14
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x18, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x13
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x17, x17, x14
fsub.d f13, f17, f16, dyn
csrrs x15, fflags, x0
c.subw x13, x13
c.ebreak
fence.i
li x14, -9223372036854775792
csrrs x15, mcause, x14
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 8(x11)
li x14, 7511118832337605477
csrrs x20, instret, x14
fence.i
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 7(x10)
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919036
c.lwsp x17, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 31
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrc x18, fflags, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x14, x18, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
li x18, 0
csrrs x20, fflags, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.d f17, f20, f15
csrrs x18, fflags, x0
csrrsi x15, dscratch1, 9
slli x16, x18, 18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
fmul.d f19, f13, f13, dyn
csrrs x14, fflags, x0
slti x18, x15, 1040
c.ebreak
fmul.s f14, f19, f13, dyn
csrrs x16, fflags, x0
csrrwi x15, mtval, 18
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 15(x9)
csrrs x18, fflags, x0
flt.d x13, f14, f19
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x16, dyn
csrrs x16, fflags, x0
divw x18, x19, x20
fleq.s x14, f20, f19
csrrs x13, fflags, x0
li x11, 2415919040
lhu x13, 15(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x14
divuw x16, x16, x17
li x13, -3686626425238082288
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x18, dpc, x13
fsgnjn.s f15, f15, f15
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x14
fence.i
c.add x13, x20
fminm.d f16, f20, f18
csrrs x19, fflags, x0
fnmadd.d f15, f20, f20, f18, rtz
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x19, x15
c.addw x13, x15
fmsub.d f15, f19, f13, f19, dyn
csrrs x15, fflags, x0
fence.i
fsgnjn.d f18, f18, f19
csrrs x17, fflags, x0
fminm.d f18, f13, f16
csrrs x13, fflags, x0
flt.d x15, f20, f15
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x20, x14, x14
fence.i
fsub.s f15, f19, f19, rne
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup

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