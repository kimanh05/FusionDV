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
li x13, 0x63254fa30e1e5d0a
li x14, 0xdaff80201731c12
li x15, 0x8153e997178623c3
li x16, 0x90d4ce2095228c2
li x17, 0xaf7b39937c3e65ab
li x18, 0xa86e9d2430771220
li x19, 0x917c62f52e97575
li x20, 0x117b79f4cd7a5728
li x8, 0x231f037b94d060de
fmv.d.x f13, x8
li x8, 0xb6e40d8266b74c4e
fmv.d.x f14, x8
li x8, 0x5bd4e2495c259a18
fmv.d.x f15, x8
li x8, 0x8fb84c1985dbb10c
fmv.d.x f16, x8
li x8, 0xbd106f53ecd089bc
fmv.d.x f17, x8
li x8, 0x450dd339fcf13f7c
fmv.d.x f18, x8
li x8, 0xd63d6ebc831a6825
fmv.d.x f19, x8
li x8, 0x7bdf5d06e5ca95a3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd8b20632b34e9964
sd x10, 0(x9)
li x10, 0x945447c8504425b0
sd x10, 8(x9)
li x10, 0x581d11162319aee3
sd x10, 16(x9)
li x10, 0xecfc7ea71e1bafdc
sd x10, 24(x9)
li x10, 0xb08da1ce1e304789
sd x10, 32(x9)
li x10, 0x67459ae7d1075be5
sd x10, 40(x9)
li x10, 0xa043f0c4b3b7d61
sd x10, 48(x9)
li x10, 0x71fa3e6839153196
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
li x13, 0 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 29
fence.i
fcvt.wu.d x14, f20, rne
csrrs x18, fflags, x0
li x18, 762373117987989400
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrc x13, mscratch, x18
li x11, 2415919059
fsw f17, 13(x11)
csrrs x19, fflags, x0
fence.i
fmin.d f15, f14, f14
csrrs x19, fflags, x0
fsgnjn.s f17, f18, f13
csrrs x17, fflags, x0
mulhu x18, x18, x19
srli x15, x20, 4
fcvt.l.d x14, f15, dyn
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x14, x18
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 14(x9)
remw x20, x16, x16
fsgnjx.d f13, f14, f20
csrrs x17, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x20, x15, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x20
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x9)
divuw x19, x15, x15
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 1(x12)
csrrs x14, fflags, x0
fence.i
c.and x15, x13
fcvt.s.l f16, x14, rtz
csrrs x18, fflags, x0
c.lui x13, 0x1c
fcvt.lu.d x14, f17, rtz
csrrs x13, fflags, x0
fcvt.s.d f13, f13, rup
csrrs x20, fflags, x0
fsqrt.s f13, f15, rdn
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
and x14, x19, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 710619282 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2844773977 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f16, f17, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 4(x12)
li x9, 2415919068
c.ld x15, 16(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f19, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fcvt.l.d x14, f15, rdn
csrrs x18, fflags, x0
fence.i
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fleq.s x19, f20, f17
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.d f18, f18, rup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1235910112 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4162776775 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi x19, -2
fcvt.s.d f20, f19, rdn
csrrs x18, fflags, x0
fleq.d x20, f18, f17
csrrs x16, fflags, x0
c.add x13, x14
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x8)
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 14(x9)
sub x18, x14, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x16, rne
csrrs x14, fflags, x0
ori x18, x15, 649
fli.s f19, 256.0
csrrs x18, fflags, x0
c.addi x14, -13
c.subw x15, x15
sraiw x14, x16, 28
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
fmul.d f14, f19, f20, rdn
csrrs x16, fflags, x0
fmul.s f16, f15, f15, dyn
csrrs x15, fflags, x0
c.addw x14, x15
fence.i
fcvt.lu.s x20, f20, dyn
csrrs x13, fflags, x0
fmax.s f15, f13, f15
csrrs x15, fflags, x0
c.addiw x16, -28
li x12, 2415919042
sh x16, 2(x12)
srl x19, x16, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 35
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x13, 0xfffe4
fence.i
fround.s f20, f14, rup
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x17, x20
flt.s x20, f19, f19
csrrs x13, fflags, x0
csrrwi x15, fflags, 5
fence.i
addiw x20, x16, -1332
fmax.d f18, f16, f16
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x13, x19
fminm.d f14, f14, f16
csrrs x17, fflags, x0
li x10, 2415919053
sb x14, 4(x10)
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x14
mulw x17, x19, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x16, x13, 296
fence.i
froundnx.s f18, f16, dyn
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 4(sp)
fence.i
fli.s f14, 65536.0
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, rup # Post data-sensitive cleanup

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