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
li x13, 0x12aa0151ad54c3ec
li x14, 0x22a69d7e52c084b2
li x15, 0xf9270d803e3ce047
li x16, 0xccf70c99216271c4
li x17, 0x24758ba91733d706
li x18, 0x8f8639e02d69eace
li x19, 0xb463b012c0964200
li x20, 0x8e5d28f0ee8ce14f
li x8, 0x7784cfdd8492953
fmv.d.x f13, x8
li x8, 0x8cb4c07dce1e88b6
fmv.d.x f14, x8
li x8, 0x835e76b7482e9a62
fmv.d.x f15, x8
li x8, 0x8ee0b1174ac7c208
fmv.d.x f16, x8
li x8, 0xddc54f8ea12017b5
fmv.d.x f17, x8
li x8, 0x9f36164cbd9174f3
fmv.d.x f18, x8
li x8, 0x350093d1ddb22057
fmv.d.x f19, x8
li x8, 0x2ee82b1929f5ee9b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd9be9d8a5004fe95
sd x10, 0(x9)
li x10, 0x1a0a6ddcbe950eb2
sd x10, 8(x9)
li x10, 0xcf6e93ee6e1ea4a
sd x10, 16(x9)
li x10, 0x73f0b2f668c0d45
sd x10, 24(x9)
li x10, 0x65f543cd7ee0c77e
sd x10, 32(x9)
li x10, 0x251fc1e661462171
sd x10, 40(x9)
li x10, 0xfb8b8740e54ff75a
sd x10, 48(x9)
li x10, 0x2e76ab11f16785ad
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 16(x11)
csrrs x16, fflags, x0
fence.i
fmul.s f19, f15, f17, rmm
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x13, 1594
fnmsub.s f17, f18, f13, f18, rup
csrrs x15, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 12(x11)
lui x13, 131072
divu x15, x15, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x13, x19, x17
fence.i
fnmsub.d f17, f13, f13, f20, rmm
csrrs x16, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x9)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x14
divu x16, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033
c.sdsp x17, 0(sp)
fsgnjn.s f19, f18, f16
csrrs x20, fflags, x0
flt.s x19, f18, f18
csrrs x18, fflags, x0
remw x17, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.s f18, f13, f14, f17, rmm
csrrs x15, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x18, x17
li x13, -9127038938678588532
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x17, instret, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
srai x13, x14, 1
fmsub.d f17, f20, f14, f19, rtz
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x14, x20
fcvt.l.s x19, f18, rne
csrrs x14, fflags, x0
c.andi x15, -30
fminm.d f18, f18, f19
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x18, x13
c.xor x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f16, f17, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f13, f15, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 7(x9)
fence.i
fsqrt.s f19, f13, rmm
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919034
c.lw x15, 0(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.s x20, f20, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.and x13, x15
c.slli x17, 9
c.srli x15, 2
fdiv.d f15, f15, f14, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f14, f19, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x18, dpc, 23
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 9(x12)
fence.i
fmv.d.x f14, x13
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 6
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x14, x15
fcvt.wu.d x14, f13, dyn
csrrs x15, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x8)
li x2, 2415919051
c.swsp x13, 4(sp)
fmaxm.d f20, f17, f16
csrrs x13, fflags, x0
fence.i
c.srli x14, 20
fence.i
srlw x14, x15, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x17, x19, -742
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x18, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.s f18, f19, f20, rup
csrrs x16, fflags, x0
flt.s x16, f16, f13
csrrs x20, fflags, x0
fcvt.l.d x15, f17, dyn
csrrs x14, fflags, x0
fcvt.s.l f18, x20, dyn
csrrs x13, fflags, x0
sllw x16, x17, x17
fclass.d x14, f19
csrrs x13, fflags, x0
fclass.s x13, f20
csrrs x17, fflags, x0
mulw x14, x16, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 40
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
remuw x15, x19, x17
c.mv x18, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x12, 2415919035
fld f13, 15(x12)
csrrs x16, fflags, x0
c.ebreak
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 55
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 3
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f16, f13, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.s f15, f19, f13
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f17, f13, f13
csrrs x18, fflags, x0
srai x19, x15, 28
fence.i
fence.i
froundnx.d f14, f15, dyn
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0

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