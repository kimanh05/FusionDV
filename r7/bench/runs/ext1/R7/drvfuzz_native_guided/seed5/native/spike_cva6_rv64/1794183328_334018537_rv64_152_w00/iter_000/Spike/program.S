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
li x13, 0xd1e0537a65dd798f
li x14, 0xb55a82e5109c4d1f
li x15, 0x6e0db931f79ab632
li x16, 0xbf33d7e3fe1694d1
li x17, 0x9215dcf27fb1f5ab
li x18, 0x85e29a4871e57558
li x19, 0x82510a6e76254e6e
li x20, 0x22291495fbacf0c7
li x8, 0x3fad38ef8c9b8aaa
fmv.d.x f13, x8
li x8, 0x4e9c121c23f7cb05
fmv.d.x f14, x8
li x8, 0x1feed27a985e3f08
fmv.d.x f15, x8
li x8, 0x9249b2dbe9cb3129
fmv.d.x f16, x8
li x8, 0x75a1f18149d25bb1
fmv.d.x f17, x8
li x8, 0x93a9e1c25f298b9e
fmv.d.x f18, x8
li x8, 0x9f93c66a8daf7d81
fmv.d.x f19, x8
li x8, 0xc432aa881368ae1d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x750a70a610ec440a
sd x10, 0(x9)
li x10, 0x44283f482f448acc
sd x10, 8(x9)
li x10, 0x26aa0c01ebf79dfb
sd x10, 16(x9)
li x10, 0x4631c27bc1493d67
sd x10, 24(x9)
li x10, 0x6cfbed7b448d5917
sd x10, 32(x9)
li x10, 0x333faf594b3cb8b0
sd x10, 40(x9)
li x10, 0x55b926c20896a94f
sd x10, 48(x9)
li x10, 0x5dd28dac7b6307b7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x17, -9223372036854775795
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x13, mcause, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.s x16, f17, f15
csrrs x14, fflags, x0
li x18, -2364312625765047888
csrrc x19, dscratch1, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x15
li x10, 2415919065
fsw f13, 9(x10)
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 40
li x2, 2415919036
c.sdsp x14, 16(sp)
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 7(x11)
fmsub.d f15, f15, f16, f18, rdn
csrrs x13, fflags, x0
fnmadd.s f20, f16, f18, f18, dyn
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x14, x13
mulh x15, x14, x19
fence.i
fmul.d f13, f13, f14, rtz
csrrs x14, fflags, x0
fsub.s f20, f17, f17, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x16, x15, 1469
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x13, 0xfffe0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x13, x15, 25
fmadd.d f13, f16, f18, f18, rup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
addiw x16, x16, 235
fcvt.d.w f19, x15
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x16, x13
li x10, 2415919047
c.sw x13, 16(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
sraw x13, x18, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x14, x20
csrrci x18, mtval, 8
fcvt.l.d x14, f19, rtz
csrrs x19, fflags, x0
fmul.s f17, f16, f17, rmm
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x16, x16, -208
fmin.s f20, f14, f19
csrrs x13, fflags, x0
slti x13, x20, 1416
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x20, x19, x17
li x2, 2415919044
c.ldsp x13, 8(sp)
divuw x20, x19, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x15, x18, 23
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x20, x15, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, rdn
csrrs x18, fflags, x0
fleq.d x20, f15, f16
csrrs x20, fflags, x0
fence.i
li x17, -3122033423101564946
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrc x13, instret, x17
fsgnj.s f20, f20, f13
csrrs x19, fflags, x0
flt.s x18, f17, f16
csrrs x14, fflags, x0
li x9, 2415919054
flw f14, 5(x9)
csrrs x18, fflags, x0
fence.i
li x15, 1721406887088375139
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x13, cycle, x15
xor x13, x13, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x20, rdn
csrrs x20, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 6(x9)
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f16, f13, f13
csrrs x13, fflags, x0
fence.i
fence.i
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 2(x12)
csrrs x15, fflags, x0
remuw x18, x19, x17
div x13, x15, x20
fence.tso
slt x13, x16, x17
addiw x16, x17, -955
li x16, -260328264609043480
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrw x20, dpc, x16
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f13, f20, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.andi x13, 15
fmadd.s f16, f14, f13, f20, dyn
csrrs x14, fflags, x0
fence.i
li x10, 2415919052
c.lw x14, 12(x10)
c.lui x19, 0xfffe4
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
rem x19, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919052
sh x20, 16(x12)
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 7(x10)
csrrs x14, fflags, x0
fence.tso
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 14(x12)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x17, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1143228055 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1219717750 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi16sp sp, 16
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x14, dyn
csrrs x16, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 38
fence.i
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand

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