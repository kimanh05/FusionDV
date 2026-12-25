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
li x13, 0x3ea0716aa43cabe2
li x14, 0xfb24d1b023da18a0
li x15, 0x62ea6b86c146865d
li x16, 0x558245fa09110c57
li x17, 0xc5f66ee9f6ac9b51
li x18, 0xddefc381f4c921e2
li x19, 0xcbd12bcddd7a9ecb
li x20, 0x76794eae50051433
li x8, 0x1aafbb1542fb027e
fmv.d.x f13, x8
li x8, 0x6ba6b14ecdc65ad7
fmv.d.x f14, x8
li x8, 0xe849e7accc977826
fmv.d.x f15, x8
li x8, 0x36ae3dfd94d597eb
fmv.d.x f16, x8
li x8, 0x5cefb9517b575c2b
fmv.d.x f17, x8
li x8, 0xb4365a5440a2c85c
fmv.d.x f18, x8
li x8, 0xd0f36a01c4b5fb1c
fmv.d.x f19, x8
li x8, 0xc014e31e308c31f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x28c4ead5cc569dc0
sd x10, 0(x9)
li x10, 0xf933054bc20a0ace
sd x10, 8(x9)
li x10, 0xedf3a4b4f69551f
sd x10, 16(x9)
li x10, 0x54ddba7db7edbcd6
sd x10, 24(x9)
li x10, 0x18becd6fcc2e91cb
sd x10, 32(x9)
li x10, 0x1e03cbed4d147b65
sd x10, 40(x9)
li x10, 0xf23cdb05ade649b7
sd x10, 48(x9)
li x10, 0x1c95a0e9d067f8fb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x14, mtval, 23
fleq.d x20, f20, f17
csrrs x13, fflags, x0
fcvt.lu.s x17, f13, dyn
csrrs x13, fflags, x0
fminm.s f16, f16, f20
csrrs x13, fflags, x0
c.srai x14, 43
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x15, x14
csrrsi x13, mscratch, 15
fcvt.lu.d x13, f17, rup
csrrs x19, fflags, x0
li x8, 2415919054
c.lw x13, 4(x8)
fli.s f13, 0x1.0p-8
csrrs x17, fflags, x0
c.nop
fsgnjx.d f17, f15, f18
csrrs x13, fflags, x0
fence.i
rem x17, x19, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x19, x20
fmadd.s f20, f17, f17, f13, dyn
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x15, x20, x19
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 5(x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fminm.d f18, f20, f19
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x15, x18
li x8, 2415919050
sd x14, 4(x8)
fmax.s f15, f19, f18
csrrs x13, fflags, x0
fltq.s x19, f15, f13
csrrs x16, fflags, x0
fence.i
flt.s x13, f16, f16
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 44
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919056
fld f19, 1(x8)
csrrs x20, fflags, x0
c.add x14, x15
fence.i
fcvt.d.s f20, f20
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f20, f16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x14, fcsr, 23
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltu x13, x13, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x14, x17, -1505
remu x20, x16, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x16, x19, 35
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x18, x20, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x13, x16
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 15(x12)
fadd.d f17, f13, f20, rtz
csrrs x15, fflags, x0
c.mv x18, x19
fleq.s x15, f20, f17
csrrs x13, fflags, x0
mulhsu x18, x19, x19
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f19, f13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sltiu x19, x18, -1689
fence.i
fence.i
flt.d x17, f16, f17
csrrs x15, fflags, x0
mulw x18, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 666338256 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 312592178 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f19, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.li x13, 15
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2997940051 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x20, 0x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 13(x9)
csrrs x20, fflags, x0
fence.i
c.li x13, 27
c.subw x14, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
c.xor x14, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x13, rup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.d f18, f16, f19, f14, rne
csrrs x17, fflags, x0
fsgnjx.s f13, f18, f18
csrrs x18, fflags, x0
fli.d f18, 8.0
csrrs x14, fflags, x0
fsub.d f17, f18, f18, rmm
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x18, x19
c.sub x14, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x16, x20, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x18, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, -11
fcvt.s.wu f13, x17, dyn
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x14, x14
remw x13, x14, x13
srliw x16, x14, 18
slliw x18, x15, 15
sraw x14, x20, x19
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 1(x11)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fli.s f16, 0.25
csrrs x17, fflags, x0
li x11, 2415919040
fsw f19, 10(x11)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f15, f13, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0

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