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
li x13, 0xfacf94e86ee4a907
li x14, 0xf9133d34238aca88
li x15, 0x50080f2aa4fb96a9
li x16, 0x28b33172a6467eba
li x17, 0x24934ceb309f84e
li x18, 0xaf885231e84d715f
li x19, 0xb9ca26b5c34ac2c3
li x20, 0x948b5d40fbef552f
li x8, 0xda723d8f32732fe0
fmv.d.x f13, x8
li x8, 0x1ecd6a73ea1a712a
fmv.d.x f14, x8
li x8, 0x6a2409603d38ebfb
fmv.d.x f15, x8
li x8, 0xdcb89f81956c6b6f
fmv.d.x f16, x8
li x8, 0xbb4cd6e1b5fcd1d0
fmv.d.x f17, x8
li x8, 0x46ec54405952e421
fmv.d.x f18, x8
li x8, 0x9c40effac5930fba
fmv.d.x f19, x8
li x8, 0xba6544eb184e8cbe
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x31ddaa65f8fb05a0
sd x10, 0(x9)
li x10, 0x43b4fc55256a79d1
sd x10, 8(x9)
li x10, 0x71bb9aa2c9c63e5
sd x10, 16(x9)
li x10, 0x9ef943eb9cb1d7dc
sd x10, 24(x9)
li x10, 0x8aa9742ca7fb04c3
sd x10, 32(x9)
li x10, 0xce69c8379b9aa5d3
sd x10, 40(x9)
li x10, 0xada5be6a47612b4
sd x10, 48(x9)
li x10, 0x5cdb918d912dd3b4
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
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addi x17, 18
li x18, 0 # SDModel boundary_value: integer boundary operand
addw x14, x18, x13
rem x14, x19, x18
c.addiw x17, 1
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x19
csrrs x19, fflags, x0
fcvt.l.d x20, f14, rtz
csrrs x17, fflags, x0
li x12, 2415919065
c.sd x14, 16(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
and x13, x14, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x18
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 0(x10)
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2629552515 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 785488922 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f18, f16, f17, f20, rtz
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraiw x15, x15, 4
fclass.d x19, f18
csrrs x17, fflags, x0
xor x14, x13, x15
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 4(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.lu.s x18, f17, rup
csrrs x15, fflags, x0
mul x18, x13, x18
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x9, 2415919067
lwu x17, 2(x9)
fence.i
fminm.s f17, f14, f19
csrrs x14, fflags, x0
fltq.d x15, f16, f19
csrrs x17, fflags, x0
srli x18, x16, 17
fmax.d f15, f13, f15
csrrs x16, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 15(x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x17, x18, 1668
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x19, x13
fsgnjn.s f19, f20, f14
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
srli x20, x18, 32
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919047
c.sdsp x13, 16(sp)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 16(x9)
csrrs x19, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 16(x10)
sllw x17, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x13, x19
li x2, 2415919060
c.swsp x16, 0(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x20
li x16, -5456857384951301269
csrrw x13, dscratch0, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x17
xori x19, x19, 1081
feq.d x20, f16, f16
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 21
li x11, 2415919058
lw x13, 11(x11)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi16sp sp, 16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 5(x12)
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x14, x17, x18
fsgnj.d f17, f16, f20
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x15, x15, x18
fence.i
li x12, 2415919044
c.ld x15, 0(x12)
slli x13, x14, 20
fcvtmod.w.d x13, f14, rtz
csrrs x14, fflags, x0
fmv.d.x f15, x18
csrrs x13, fflags, x0
c.lui x16, 0xfffe6
fdiv.s f16, f14, f14, rup
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x20
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x20, fflags, x0
fround.s f16, f17, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f14, f18, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2374380046 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3448471851056678168 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1537407475001042527 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
sltiu x17, x16, 677
li x2, 2415919037
c.swsp x15, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
divu x16, x18, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, rup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, dyn
csrrs x17, fflags, x0
c.add x13, x14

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