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
li x13, 0x4773e92771d658a2
li x14, 0x6bfb8b5a0cad2c4a
li x15, 0x5300e7559508256b
li x16, 0xa49fd11d52a4cf46
li x17, 0xc272a1e525747566
li x18, 0xe8d8d12a6f8c438f
li x19, 0x5391faa0b867284d
li x20, 0x60f40e2e88d13743
li x8, 0xb6d570eba6bd5020
fmv.d.x f13, x8
li x8, 0xea22076fd1f17ace
fmv.d.x f14, x8
li x8, 0xd8b20cd2f3c2fcb
fmv.d.x f15, x8
li x8, 0xa6007a652371764e
fmv.d.x f16, x8
li x8, 0xd1397eac45a9a20d
fmv.d.x f17, x8
li x8, 0xf4e3defe48dc16ba
fmv.d.x f18, x8
li x8, 0xadd383b913c97132
fmv.d.x f19, x8
li x8, 0x3a35976a317c06c1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x23fc33dddf7483eb
sd x10, 0(x9)
li x10, 0xcb3a326780113a84
sd x10, 8(x9)
li x10, 0xcb87c976ce7755
sd x10, 16(x9)
li x10, 0x48d77871b7870cc8
sd x10, 24(x9)
li x10, 0x1a778af9b989c2d2
sd x10, 32(x9)
li x10, 0x9fe11125ee743450
sd x10, 40(x9)
li x10, 0xf6e8c384d1d8de45
sd x10, 48(x9)
li x10, 0x1dc279ab05052555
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
lui x18, 208896
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x20, x15
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x17, x17
divu x13, x15, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.s x13, f13, rup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x17
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x16, -410
li x13, -6993055055941475198
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrw x15, dscratch0, x13
divw x16, x15, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1677363053 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3404483051 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x15, 192512
fli.s f13, 0.5
csrrs x14, fflags, x0
c.mv x20, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x20, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x13, x17
fminm.d f19, f19, f19
csrrs x16, fflags, x0
fadd.s f17, f18, f15, rne
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x14, fflags, 8
c.or x14, x14
fltq.s x15, f13, f16
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x20, f13, f13
csrrs x14, fflags, x0
c.andi x14, -32
csrrwi x19, fcsr, 20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
fadd.s f16, f16, f13, rdn
csrrs x16, fflags, x0
li x11, 2415919046
sh x16, 15(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fmax.d f15, f17, f19
csrrs x16, fflags, x0
fltq.s x14, f17, f15
csrrs x19, fflags, x0
csrrci x17, dscratch1, 10
mul x17, x13, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
sllw x14, x20, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
srai x17, x20, 46
fli.d f19, 8.0
csrrs x18, fflags, x0
fsgnjx.d f18, f16, f16
csrrs x19, fflags, x0
li x11, 2415919035
sw x16, 0(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2781424424451338314 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8101596146071532063 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.s.wu f19, x16, dyn
csrrs x20, fflags, x0
flt.s x14, f16, f18
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x15, x15
fnmsub.s f13, f17, f16, f16, dyn
csrrs x20, fflags, x0
remu x15, x15, x14
sllw x18, x18, x20
c.ebreak
c.ebreak
flt.s x15, f15, f19
csrrs x15, fflags, x0
fence.i
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x14, x16
fence.i
fence.i
fltq.d x16, f18, f19
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 16(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fence.i
mulhsu x19, x17, x19
c.li x17, -9
fence.i
csrrsi x16, frm, 29
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x14, rne
csrrs x17, fflags, x0
fmv.x.d x18, f16
csrrs x17, fflags, x0
addw x14, x19, x18
fcvt.wu.s x15, f17, dyn
csrrs x15, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
sltiu x15, x14, 14
sraiw x15, x16, 14
sllw x19, x14, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f13, f14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.and x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.slli x19, 46
fcvt.lu.d x20, f13, dyn
csrrs x18, fflags, x0
c.lui x16, 0x2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.d f18, f20, f17
csrrs x20, fflags, x0
fcvt.d.wu f15, x17
csrrs x17, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, 21
fence.i
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 10(x10)
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2454242869 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3899824904 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919072
c.sd x14, 8(x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand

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