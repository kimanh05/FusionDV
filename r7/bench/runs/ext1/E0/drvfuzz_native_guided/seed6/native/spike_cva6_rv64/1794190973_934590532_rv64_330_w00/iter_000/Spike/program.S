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
li x13, 0xb1b87b2519a5cc46
li x14, 0x8e3af7ae1f66d395
li x15, 0x9e0060c1ee366e0d
li x16, 0x6374539f64fe69a
li x17, 0xc0ed41fee72a67db
li x18, 0xeaecc2e5841c079a
li x19, 0x74ccbcdca2242de1
li x20, 0xe46b8e65dcaaa5a0
li x8, 0x4d39adfb0034e6e3
fmv.d.x f13, x8
li x8, 0xbbd57ab78363e792
fmv.d.x f14, x8
li x8, 0xde1c763b4e4f3607
fmv.d.x f15, x8
li x8, 0xfe7aca20f572a06
fmv.d.x f16, x8
li x8, 0x9a8f99d4aa1ebc56
fmv.d.x f17, x8
li x8, 0x6321d63a96f7e017
fmv.d.x f18, x8
li x8, 0x278392d97d4cbb32
fmv.d.x f19, x8
li x8, 0xf82ccb0f9e728b8c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1320725475f5242f
sd x10, 0(x9)
li x10, 0xb95d5aaaf76cd6dc
sd x10, 8(x9)
li x10, 0x99aa38d2e530fb2e
sd x10, 16(x9)
li x10, 0x88cff996c6d2b231
sd x10, 24(x9)
li x10, 0xbdb97fd40d0074bb
sd x10, 32(x9)
li x10, 0x7c283a4e2ee03142
sd x10, 40(x9)
li x10, 0xcaa5f8973f04328f
sd x10, 48(x9)
li x10, 0x401f4edc79f436d1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x11, 2415919036
sb x19, 12(x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x15
fltq.s x19, f19, f19
csrrs x13, fflags, x0
froundnx.d f20, f20, dyn
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x20
addw x16, x14, x17
fdiv.s f20, f18, f15, rdn
csrrs x15, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 9(x10)
fmaxm.d f20, f14, f13
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x14, x15
addw x15, x14, x19
fcvt.l.d x13, f13, rup
csrrs x14, fflags, x0
c.mv x16, x20
div x20, x20, x20
fcvt.s.l f14, x14, dyn
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, rtz
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f19, f16, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 15(x12)
remw x15, x15, x19
c.sub x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x15, x15, x17
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 4
csrrc x20, frm, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
remu x14, x18, x20
fence.i
fltq.s x17, f14, f17
csrrs x19, fflags, x0
fence.i
fminm.s f16, f13, f17
csrrs x17, fflags, x0
fmv.x.d x15, f19
csrrs x20, fflags, x0
fence.i
li x2, 2415919054
c.sdsp x14, 8(sp)
mulw x19, x14, x17
fmul.d f13, f13, f14, rne
csrrs x20, fflags, x0
c.or x13, x13
fli.d f17, 256.0
csrrs x14, fflags, x0
li x8, 2415919056
sh x18, 15(x8)
rem x16, x20, x18
fmv.w.x f17, x13
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3531602288 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2737498586 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f14, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.lu.d x16, f14, rtz
csrrs x14, fflags, x0
li x2, 2415919041
c.sdsp x18, 0(sp)
li x10, 2415919070
lbu x14, 13(x10)
fence.i
fleq.d x18, f19, f20
csrrs x16, fflags, x0
fmv.x.d x17, f19
csrrs x15, fflags, x0
li x16, -1390821318105885377
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrc x17, mtval2, x16
remuw x16, x13, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f15, f18, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.d f18, f14, f13
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2367822548 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1204794567 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addi x15, 5
andi x20, x19, 1285
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f14, f17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
divw x16, x14, x15
c.slli x18, 49
rem x19, x18, x20
slli x14, x16, 29
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x20, x16, 680
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slti x19, x17, -1392
c.li x19, 30
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x13
csrrs x13, fflags, x0
c.subw x15, x13
fnmadd.s f19, f17, f13, f17, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.d x13, f20
csrrs x18, fflags, x0
csrrsi x16, fflags, 26
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 4(x12)
fence.i
c.lui x19, 0xfffee
sraiw x20, x13, 1
fsgnjn.d f19, f18, f18
csrrs x13, fflags, x0
fence.i
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 1(x8)
csrrs x16, fflags, x0
fcvt.wu.s x15, f16, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x18, x15, 963
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919049
fsw f20, 3(x8)
csrrs x13, fflags, x0
fence.i
fcvt.s.lu f16, x17, rdn
csrrs x16, fflags, x0
li x18, 4
csrrw x20, fflags, x18
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x17
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f17, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f20, f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup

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