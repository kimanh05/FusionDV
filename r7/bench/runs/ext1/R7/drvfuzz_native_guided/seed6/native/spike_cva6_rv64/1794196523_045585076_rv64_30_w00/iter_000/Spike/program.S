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
li x13, 0xdb14bd8063afe927
li x14, 0xedd8210a3207ff74
li x15, 0x52f23949a0fbf436
li x16, 0xffa0c2eb0b8c5d2f
li x17, 0xcbffeb7dafb25701
li x18, 0x387d6c5c9173d437
li x19, 0x22183bc361be7db
li x20, 0x4667a1d171f872ec
li x8, 0x9e753a572ba71a3b
fmv.d.x f13, x8
li x8, 0xa083d59cdb0b243c
fmv.d.x f14, x8
li x8, 0x9aa5c08c029b0489
fmv.d.x f15, x8
li x8, 0x59981fc0790c3517
fmv.d.x f16, x8
li x8, 0x74c6b09114460088
fmv.d.x f17, x8
li x8, 0x78ecfec43b0288c6
fmv.d.x f18, x8
li x8, 0xf262485fabb13d35
fmv.d.x f19, x8
li x8, 0xaaf7b4d81415427a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2b7ca532173adb2e
sd x10, 0(x9)
li x10, 0xc7bf8df4dc3844e1
sd x10, 8(x9)
li x10, 0xe6d4b1a80258f6bc
sd x10, 16(x9)
li x10, 0xd95fbddb7ef28555
sd x10, 24(x9)
li x10, 0x40e4e6aec1900a09
sd x10, 32(x9)
li x10, 0xc59ee866aadb2708
sd x10, 40(x9)
li x10, 0x1fd8568fd0e3db83
sd x10, 48(x9)
li x10, 0xb50abef06d6b5a9d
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
fmul.d f17, f18, f13, rup
csrrs x17, fflags, x0
fence.i
fence.i
c.li x20, 18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x13, x15, 34
li x9, 2415919054
c.lw x15, 12(x9)
addiw x16, x14, 1890
remw x18, x13, x14
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x9)
sllw x16, x16, x18
fcvt.d.s f16, f13
csrrs x14, fflags, x0
fence.i
c.nop
fclass.d x19, f14
csrrs x15, fflags, x0
fcvt.wu.s x18, f20, rmm
csrrs x18, fflags, x0
sraiw x14, x15, 19
fence.i
c.sub x13, x15
c.li x19, -9
fence.i
fcvt.lu.d x14, f17, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x9)
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 5(x8)
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srl x15, x17, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x15, x13, x15
slli x13, x16, 3
flt.d x14, f14, f14
csrrs x16, fflags, x0
fence.i
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 3(x8)
csrrs x13, fflags, x0
remu x19, x19, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 16(sp)
mulhu x20, x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
divw x13, x20, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -2748765839337747834 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3911494983257733700 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x19, 28
fdiv.d f14, f19, f13, rdn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f20, f14, f20
csrrs x15, fflags, x0
li x12, 2415919039
fsd f20, 9(x12)
csrrs x15, fflags, x0
fsgnj.s f15, f19, f15
csrrs x16, fflags, x0
li x19, -4099301221386496100
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrw x16, cycle, x19
fence.i
fcvtmod.w.d x17, f19, rtz
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x14, x18
li x12, 2415919034
c.lw x14, 4(x12)
c.srli x14, 51
fclass.d x20, f16
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x17, x14, 1811
fcvt.d.l f20, x18, rtz
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, rne
csrrs x17, fflags, x0
c.ebreak
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x17, x16, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 10
li x10, 2415919052
ld x17, 0(x10)
c.add x13, x19
flt.s x17, f16, f17
csrrs x19, fflags, x0
fsgnj.s f13, f16, f15
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x19, x14
fleq.s x17, f16, f17
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sra x13, x13, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.s f17, f19, f16
csrrs x14, fflags, x0
li x2, 2415919053
c.lwsp x16, 16(sp)
fnmsub.d f20, f18, f19, f19, rup
csrrs x16, fflags, x0
divu x15, x15, x14
fminm.s f17, f15, f14
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3186971572156816996 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x20, x16, 25
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x15, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
addiw x18, x17, 1641
li x20, 0 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x16, x18
fence o, ir
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
rem x13, x17, x20
fcvt.d.s f18, f17
csrrs x16, fflags, x0
fence.i
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 11(x12)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f20, f17, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0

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