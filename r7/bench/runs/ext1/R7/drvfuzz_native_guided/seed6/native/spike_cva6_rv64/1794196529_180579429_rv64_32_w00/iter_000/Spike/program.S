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
li x13, 0x1de1aea755806d3e
li x14, 0x2f451cd3cc94a19c
li x15, 0x8e83274dbd98a0a0
li x16, 0xca969951a0223998
li x17, 0x31f4fb527f461a5d
li x18, 0x9af746a05b92fb9
li x19, 0x43b2caa5d8b12fe8
li x20, 0x271a4ca547f8d50a
li x8, 0xe79ae24d9c6f82f7
fmv.d.x f13, x8
li x8, 0x587b8584ecfe3ab9
fmv.d.x f14, x8
li x8, 0x574b57a64252ffa1
fmv.d.x f15, x8
li x8, 0xba5271b6361ebcf8
fmv.d.x f16, x8
li x8, 0xb3ec9c64d6cc7d2f
fmv.d.x f17, x8
li x8, 0x135de2519a28f905
fmv.d.x f18, x8
li x8, 0xc75558b4016b4684
fmv.d.x f19, x8
li x8, 0x8532212a3aee058
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5548749060515e2f
sd x10, 0(x9)
li x10, 0x826afcb32173754a
sd x10, 8(x9)
li x10, 0xbd2717c6e88b992d
sd x10, 16(x9)
li x10, 0xe12dbab30a73c06
sd x10, 24(x9)
li x10, 0xe2f78515f0b55beb
sd x10, 32(x9)
li x10, 0xe38c6624b2c10c58
sd x10, 40(x9)
li x10, 0xac6210278265efb
sd x10, 48(x9)
li x10, 0x5300a5c62f996672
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
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x16, 56
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f13, f19, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x16
fence.i
li x9, 2415919032
c.lw x15, 8(x9)
fcvt.d.wu f18, x16
csrrs x13, fflags, x0
fmul.s f14, f15, f18, rne
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x20, fflags, x0
mulhu x18, x20, x13
li x13, -4659225264286247076
csrrc x14, dpc, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
c.ebreak
remw x19, x15, x14
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x17, x15
fmaxm.s f14, f14, f15
csrrs x18, fflags, x0
fli.d f20, 1.25
csrrs x19, fflags, x0
fence.i
mulhu x20, x18, x20
fround.s f17, f16, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1847877048257767975 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -693806068968181695 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.d x20, f16, f19
csrrs x17, fflags, x0
li x8, 2415919059
c.ld x15, 8(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
srliw x17, x13, 14
c.li x13, -15
fcvt.d.s f14, f16
csrrs x14, fflags, x0
li x2, 2415919046
c.ldsp x18, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 15(x11)
csrrs x18, fflags, x0
fmul.d f16, f18, f16, rdn
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x18, x16, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
fence.i
fsub.s f19, f15, f16, rup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x12)
fnmadd.s f20, f14, f20, f20, rtz
csrrs x13, fflags, x0
li x11, 2415919039
c.ld x15, 8(x11)
fcvt.s.lu f19, x15, dyn
csrrs x17, fflags, x0
fence.i
c.ebreak
fence.i
li x13, -4913491272112333020
csrrc x17, mscratch, x13
mulhu x18, x18, x18
fltq.s x16, f15, f16
csrrs x14, fflags, x0
li x11, 2415919052
lw x20, 16(x11)
li x12, 2415919071
fsd f18, 2(x12)
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -8940495925294619118 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4287061314492991523 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 13
csrrw x18, fflags, x16
fence.i
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 5(x9)
csrrs x13, fflags, x0
fleq.s x18, f16, f15
csrrs x19, fflags, x0
fli.d f19, 0x1.0p-4
csrrs x13, fflags, x0
fmv.d.x f19, x15
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x17, x18
li x12, 2415919054
fsd f14, 4(x12)
csrrs x19, fflags, x0
fsqrt.s f14, f17, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f14, f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.subw x13, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x16
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 11(x9)
fleq.s x17, f19, f19
csrrs x13, fflags, x0
froundnx.d f14, f13, rdn
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 15(x12)
fence.i
mulh x15, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.mv x18, x20
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x17
mul x14, x15, x20
srai x20, x15, 59
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x19, x13, x20
li x8, 2415919034
sb x14, 10(x8)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 12(sp)
sltiu x13, x14, 194
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srliw x20, x17, 17
fence.i
mulhsu x13, x14, x19
fmin.d f18, f16, f15
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.d f14, f13, f14, f13, rdn
csrrs x20, fflags, x0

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