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
li x13, 0x5de64e5ab39922d3
li x14, 0xd93aaa8cb0bf597a
li x15, 0x36bb3dd2bac6a1ab
li x16, 0xec8f1d24def24c40
li x17, 0xbd9a7c619d1613df
li x18, 0xdf1e7ba79b7418d7
li x19, 0x63a94c84c7c03293
li x20, 0xe4e8446d4dd10578
li x8, 0xfc879fc9c7cdcd17
fmv.d.x f13, x8
li x8, 0x97082b957913df7e
fmv.d.x f14, x8
li x8, 0x641086bd204fbce3
fmv.d.x f15, x8
li x8, 0xb2475c29c2c7d309
fmv.d.x f16, x8
li x8, 0xae535018306b29a1
fmv.d.x f17, x8
li x8, 0x4b63ee552fddab87
fmv.d.x f18, x8
li x8, 0x2023b7c922791bb1
fmv.d.x f19, x8
li x8, 0xad6ce8eaf890b110
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x46572d3a3b712346
sd x10, 0(x9)
li x10, 0x32ddaa5acd80078d
sd x10, 8(x9)
li x10, 0xc204ec9b1f0a9200
sd x10, 16(x9)
li x10, 0x234a7d36b7424336
sd x10, 24(x9)
li x10, 0x8425856b27decec9
sd x10, 32(x9)
li x10, 0x58f03ed8d3be5643
sd x10, 40(x9)
li x10, 0x8b7cb3536f4712f6
sd x10, 48(x9)
li x10, 0xe2fe2c6e8c562e0e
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
fence.i
c.and x15, x13
fence.i
lui x16, 806912
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f14, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x16, x14, x13
sraw x13, x16, x19
fli.d f14, 128.0
csrrs x13, fflags, x0
c.add x20, x15
fli.s f15, 1.5
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x16, x16, x19
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 4(x8)
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f13, f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
or x16, x18, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x15
fltq.s x15, f19, f20
csrrs x19, fflags, x0
fence.i
fmul.d f15, f20, f18, rup
csrrs x14, fflags, x0
fcvt.wu.s x20, f19, dyn
csrrs x15, fflags, x0
li x16, 6960849588666884678
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x18, instret, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x15
feq.s x14, f15, f18
csrrs x18, fflags, x0
fltq.d x16, f14, f14
csrrs x17, fflags, x0
div x19, x14, x19
c.addi x16, 3
fnmsub.d f20, f20, f18, f15, dyn
csrrs x20, fflags, x0
sraw x13, x16, x16
c.or x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.s f17, f20, f17
csrrs x17, fflags, x0
fence.i
flt.s x19, f15, f18
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f15, f18, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.s f15, f17, f19, rup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x20, x19
li x17, -229171252558528058
csrrw x15, instret, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x17, -1161
fround.s f14, f18, rup
csrrs x17, fflags, x0
divw x18, x13, x19
srl x20, x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919071
c.sdsp x16, 8(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, 13
fence.i
sraiw x19, x17, 15
divw x20, x18, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x19, x15, 970
li x8, 2415919040
c.sd x15, 8(x8)
remu x20, x13, x13
fence.i
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x17, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, dyn
csrrs x17, fflags, x0
fltq.d x13, f19, f15
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
fli.d f18, 0.25
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 3(x12)
csrrs x18, fflags, x0
li x17, 7308965397012873049
csrrc x15, dscratch1, x17
slliw x13, x13, 16
li x11, 2415919071
c.sw x15, 12(x11)
fence.i
fsgnjx.d f19, f19, f18
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x15, x15, x20
remuw x19, x17, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f20, f17, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033
fsw f17, 16(x8)
csrrs x13, fflags, x0
slti x15, x20, 1051
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 13(x9)
fence.i
li x9, 2415919057
fld f17, 1(x9)
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f14, 0x1.0p-16
csrrs x19, fflags, x0
fmaxm.s f15, f18, f14
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
srl x16, x13, x15
fle.d x14, f14, f18
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x13, x20, x18
csrrwi x15, cycle, 5
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addi16sp sp, 16
fmv.d.x f17, x20
csrrs x16, fflags, x0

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