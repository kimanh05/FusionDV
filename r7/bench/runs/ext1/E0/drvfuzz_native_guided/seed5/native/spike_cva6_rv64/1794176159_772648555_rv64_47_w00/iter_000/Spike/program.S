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
li x13, 0xb287cbc6a3ad1276
li x14, 0x8d4b699f35679ae
li x15, 0xe87f7fabd0c0fe9d
li x16, 0xfe3dc4f9d4aa8329
li x17, 0xecd737bd251a4593
li x18, 0xf71e35cc4f4fd7a0
li x19, 0xe657c45b02c73deb
li x20, 0xbe85f81a1e4546b0
li x8, 0x98d87bcb9602206a
fmv.d.x f13, x8
li x8, 0xf96d88f551e540a9
fmv.d.x f14, x8
li x8, 0xbfb47fbbe2df7b5f
fmv.d.x f15, x8
li x8, 0xcd2cc3168705188c
fmv.d.x f16, x8
li x8, 0x2c7e81922e699443
fmv.d.x f17, x8
li x8, 0x5d0365e9a5ade6d0
fmv.d.x f18, x8
li x8, 0xf89c35142840e064
fmv.d.x f19, x8
li x8, 0xebdda5921a130757
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe66bcf73e7c3f688
sd x10, 0(x9)
li x10, 0x4aa81bf9ca0be528
sd x10, 8(x9)
li x10, 0xabf3ade762c39344
sd x10, 16(x9)
li x10, 0xd78600b67096a14a
sd x10, 24(x9)
li x10, 0xa0fb1cba6c52ff14
sd x10, 32(x9)
li x10, 0x4e10949a10cdaa46
sd x10, 40(x9)
li x10, 0xa07b493466466991
sd x10, 48(x9)
li x10, 0x34eb7800a5fd69da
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
fsgnjn.d f13, f15, f15
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x15, x20
c.add x18, x17
li x11, 2415919052
lbu x16, 11(x11)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 4(x8)
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.slli x19, 16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x18, 8
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x17, x13
fcvt.w.d x17, f17, rtz
csrrs x19, fflags, x0
csrrwi x18, dcsr, 15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x19, mtval, 24
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 10(x8)
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 1(x11)
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, -569
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 55
li x19, -1 # SDModel boundary_value: integer boundary operand
sllw x20, x19, x16
fltq.s x17, f15, f20
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
feq.d x15, f20, f15
csrrs x18, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x19, x20, 1656
li x12, 2415919055
fsw f16, 3(x12)
csrrs x18, fflags, x0
fsub.s f15, f15, f19, rmm
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x20, x19
fnmadd.d f20, f14, f19, f14, rup
csrrs x14, fflags, x0
fmul.s f13, f15, f20, dyn
csrrs x16, fflags, x0
fmaxm.d f15, f17, f18
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ori x16, x20, 803
fsub.s f18, f17, f16, rdn
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fcvt.d.wu f19, x20
csrrs x20, fflags, x0
fence.i
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x13, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 14(x9)
fmax.d f17, f20, f18
csrrs x20, fflags, x0
fli.d f19, 0.75
csrrs x20, fflags, x0
fence.i
c.xor x13, x15
li x11, 2415919057
flw f15, 9(x11)
csrrs x18, fflags, x0
div x19, x16, x16
fcvt.s.wu f13, x13, rdn
csrrs x16, fflags, x0
froundnx.d f18, f13, rup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x19
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x18, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x14, x17, -1167
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 16(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 20
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x20, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -15
fence.i
c.li x13, -18
fsgnjn.d f15, f18, f13
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sraiw x20, x13, 19
divuw x16, x16, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1025851179 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2893131652 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.l f20, x16, rne
csrrs x16, fflags, x0
li x11, 2415919065
sw x14, 13(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
remw x19, x15, x20
fence.i
c.lui x16, 0x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.s f16, f13, f17
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f13, f19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.sub x13, x13
fli.s f17, 0.375
csrrs x20, fflags, x0
csrrci x17, fflags, 15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slti x13, x19, 942
fcvt.s.lu f19, x13, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 15(x8)
c.lui x17, 0xffff7
fence.i
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x16
mulh x20, x13, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 8(sp)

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