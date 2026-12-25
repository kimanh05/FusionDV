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
li x13, 0x24f64d801555106c
li x14, 0xd5c83b61a79fc3d
li x15, 0x19dda558d80156c9
li x16, 0xad2321c121c27bdf
li x17, 0xc843b9140747a8b3
li x18, 0x60129dd541783f30
li x19, 0x665163d5ea92130c
li x20, 0xc80b147a875c3322
li x8, 0x2cd2d4ff0ce84246
fmv.d.x f13, x8
li x8, 0xb43824a9f76d3b0b
fmv.d.x f14, x8
li x8, 0x67886d2bb1f19403
fmv.d.x f15, x8
li x8, 0xf29e94a04eda7961
fmv.d.x f16, x8
li x8, 0x37c7bca16f2855fa
fmv.d.x f17, x8
li x8, 0xb42b98a35207a6c8
fmv.d.x f18, x8
li x8, 0xc9fe99d21c8d733f
fmv.d.x f19, x8
li x8, 0x3f843d04d2f379be
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x12506100d5ff3851
sd x10, 0(x9)
li x10, 0xff8003e306f4df01
sd x10, 8(x9)
li x10, 0x155c82cbe493384
sd x10, 16(x9)
li x10, 0xeec252f93d0d19ec
sd x10, 24(x9)
li x10, 0xd2b0f25fe8b586bd
sd x10, 32(x9)
li x10, 0xa587ce7e7870887c
sd x10, 40(x9)
li x10, 0xadd8fb600ffd1ca5
sd x10, 48(x9)
li x10, 0x9cb6932d88911c2b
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
fence.i
c.srai x14, 58
remw x20, x18, x14
li x12, 2415919066
lbu x17, 16(x12)
addw x18, x20, x18
fsqrt.s f16, f14, dyn
csrrs x19, fflags, x0
li x8, 2415919048
fsd f13, 13(x8)
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fltq.s x14, f18, f19
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence ow, iow
fmin.s f16, f19, f19
csrrs x14, fflags, x0
li x20, -4029391432540974816
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x16, cycle, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x19, x15, x13
fsgnjx.s f16, f15, f19
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
c.mv x15, x18
fence.i
fle.d x19, f19, f16
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x20, x13
fnmadd.s f16, f18, f15, f16, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.s f13, f19, dyn
csrrs x15, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x13, x20
fsqrt.s f16, f17, rup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x15, x13, x19
li x2, 2415919050
c.swsp x15, 12(sp)
li x18, -1 # SDModel boundary_value: integer boundary operand
srl x16, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 7(x8)
csrrs x20, fflags, x0
fnmadd.d f19, f18, f20, f15, rdn
csrrs x16, fflags, x0
fence.i
divw x20, x19, x19
mul x16, x17, x14
fminm.d f14, f19, f20
csrrs x19, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x9)
li x9, 2415919036
fsw f18, 15(x9)
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f16, f20, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.d.x f17, x16
csrrs x20, fflags, x0
mulhsu x13, x16, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.s f16, f14, f14, f18, dyn
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x14
fminm.d f13, f15, f14
csrrs x19, fflags, x0
fcvt.lu.d x16, f13, rne
csrrs x17, fflags, x0
fnmadd.d f13, f13, f20, f14, dyn
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x19, x17
sltu x20, x18, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
xor x14, x20, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 8(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x17
li x12, 2415919050
sw x19, 13(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 904189304 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1338845238 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f14, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x15, dyn
csrrs x17, fflags, x0
li x17, 2158179245316860616
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x18, dscratch0, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addiw x17, 30
sra x18, x17, x15
fcvt.d.w f20, x20
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x17, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f16, f17, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 42
li x19, 1 # SDModel boundary_value: integer boundary operand
srliw x20, x19, 25
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
sraiw x20, x19, 23
fence.i
or x13, x18, x17
c.or x15, x15
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.s f13, f17
csrrs x20, fflags, x0
lui x16, 32768
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 25
fmaxm.s f15, f16, f15
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.d f13, f15, rne
csrrs x20, fflags, x0
c.srli x14, 55
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x16, x18
div x19, x19, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x15, fflags, x0
csrrwi x18, dpc, 4
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0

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