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
li x13, 0x67bb94dc9b33e378
li x14, 0xda1039a164ce3072
li x15, 0xb9bc20ea7c9172d5
li x16, 0x7bb118dbbdce6f4e
li x17, 0x3a7a9b7e4b039aba
li x18, 0x6cc60193b44ff5a7
li x19, 0xb5120ffe562bb8dc
li x20, 0x54f553ec61b9173b
li x8, 0x98fbc3169824fc96
fmv.d.x f13, x8
li x8, 0xd090ca81553c9c20
fmv.d.x f14, x8
li x8, 0x2a22913c7dddde98
fmv.d.x f15, x8
li x8, 0x932e2628a460bd51
fmv.d.x f16, x8
li x8, 0x3d040fe0638df6d8
fmv.d.x f17, x8
li x8, 0xa7c3d8e36e3014c3
fmv.d.x f18, x8
li x8, 0xa7d3ce3788ec5e79
fmv.d.x f19, x8
li x8, 0xb339488b3c63ccd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdb8f2bd6ab126ba
sd x10, 0(x9)
li x10, 0x5ed70935195decd2
sd x10, 8(x9)
li x10, 0x5ea8f88b0f91d23a
sd x10, 16(x9)
li x10, 0x36053db347228caf
sd x10, 24(x9)
li x10, 0x16be695fe9c2a0c1
sd x10, 32(x9)
li x10, 0xb53ca6c33733dc2a
sd x10, 40(x9)
li x10, 0xa53903862635a3a
sd x10, 48(x9)
li x10, 0xfa450afd5d4c554d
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
csrrci x16, mtval, 10
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -6815106874297046250 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8130458273022384875 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f15, f20, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
andi x15, x16, 1080
fcvt.lu.s x15, f16, rtz
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919038
flw f13, 14(x12)
csrrs x14, fflags, x0
remu x13, x15, x16
fence.i
fmul.s f15, f20, f19, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.andi x14, -17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x13, x20, -954
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x18, f15, f16
csrrs x17, fflags, x0
fcvt.wu.d x20, f14, rup
csrrs x16, fflags, x0
fence.i
divuw x19, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f17, f19, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x19, 0x2
sltu x14, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f15, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fclass.s x19, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.sub x13, x13
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x19, x13
fcvt.w.d x15, f17, rne
csrrs x18, fflags, x0
fence.i
add x20, x18, x13
fence.i
c.xor x15, x13
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x19, x18, 213
fround.d f15, f14, dyn
csrrs x13, fflags, x0
slt x17, x13, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 44
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x15, x14
fnmadd.d f17, f19, f14, f14, rtz
csrrs x14, fflags, x0
fence.i
divuw x15, x16, x16
mulhu x13, x20, x18
srli x20, x20, 3
c.srli x13, 11
c.slli x16, 38
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919047
sd x15, 3(x8)
fmax.s f15, f20, f13
csrrs x20, fflags, x0
fcvt.wu.s x20, f14, dyn
csrrs x18, fflags, x0
li x2, 2415919048
c.lwsp x15, 16(sp)
csrrci x15, dscratch0, 4
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 14(x12)
mulw x14, x18, x20
c.mv x17, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x18, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 16(x9)
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x15, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addi x13, 18
fminm.d f18, f17, f19
csrrs x18, fflags, x0
fcvt.s.lu f17, x18, rne
csrrs x16, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 10(x11)
li x19, 2
csrrw x19, fflags, x19
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x9)
fence.i
c.addi x20, -6
fcvt.l.s x17, f14, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.s f20, f16, f15, rdn
csrrs x17, fflags, x0
fence.i
fclass.d x18, f15
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x16, x13
fence.i
fmv.w.x f19, x13
csrrs x19, fflags, x0
fmaxm.d f13, f13, f15
csrrs x13, fflags, x0
fleq.s x16, f16, f13
csrrs x15, fflags, x0
c.sub x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
fsgnj.d f19, f20, f17
csrrs x15, fflags, x0
remw x17, x13, x13
fli.s f18, -1.0
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
ori x19, x15, 1799
fcvt.w.s x18, f14, dyn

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