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
li x13, 0xa250c99f2a4855e7
li x14, 0x440fa9353f9ba51e
li x15, 0xeb3b44d5dddaa19a
li x16, 0xcd7d58fa9d86d1fd
li x17, 0xd7969a3a2036d2aa
li x18, 0xb38d694aa4ab6789
li x19, 0x43a493a536f22f08
li x20, 0x74da9adfd648187b
li x8, 0xb9b46a5986c62846
fmv.d.x f13, x8
li x8, 0x1314b98bb3ce9f42
fmv.d.x f14, x8
li x8, 0xf57385a7fad1aec0
fmv.d.x f15, x8
li x8, 0xe79aaf1eed93757a
fmv.d.x f16, x8
li x8, 0xde38cc2b20fc3fd5
fmv.d.x f17, x8
li x8, 0x4c5946ffc8910615
fmv.d.x f18, x8
li x8, 0x2581d6916e687caf
fmv.d.x f19, x8
li x8, 0xe3d926e494af5724
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4bd8a4fc43ecdad8
sd x10, 0(x9)
li x10, 0x18d9c1b0c9235e4b
sd x10, 8(x9)
li x10, 0x484bca27498717a9
sd x10, 16(x9)
li x10, 0xf87dc77517d822ba
sd x10, 24(x9)
li x10, 0xda7400d02f34f990
sd x10, 32(x9)
li x10, 0x8bf4faf9eedd66f9
sd x10, 40(x9)
li x10, 0x5ede3fc7c93c3c45
sd x10, 48(x9)
li x10, 0x39a9d98779d52e46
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
li x9, 2415919034
fsd f14, 4(x9)
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x18, x14
fcvt.l.d x15, f19, rdn
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.mv x16, x18
remw x13, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -6657484945728692928 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1831299219309713103 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x12)
c.addi16sp sp, 16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x17, x19, x15
c.ebreak
fence.i
mul x17, x13, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
sltu x15, x14, x17
li x9, 2415919057
fsw f13, 5(x9)
csrrs x14, fflags, x0
fmv.w.x f15, x19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi16sp sp, 16
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x19, x17
li x2, 2415919044
c.swsp x16, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f17, f14, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919062
c.sw x13, 16(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f13, f13, f17
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 15(x9)
csrrs x16, fflags, x0
c.sub x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 8(x10)
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x20, x15
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltu x16, x16, x16
srliw x17, x14, 4
fclass.s x13, f18
csrrs x13, fflags, x0
li x20, -4655218823625491732
csrrs x17, dpc, x20
divuw x20, x17, x20
fli.d f18, 0.3125
csrrs x15, fflags, x0
addw x13, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.d f16, f18, rne
csrrs x13, fflags, x0
fclass.s x18, f19
csrrs x16, fflags, x0
fence.i
fcvt.w.s x19, f15, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrci x13, dscratch1, 27
flt.d x14, f13, f14
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x20, x13, x17
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, dyn
csrrs x19, fflags, x0
c.ebreak
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 5(x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x16, rup
csrrs x13, fflags, x0
fcvt.lu.d x19, f18, rup
csrrs x13, fflags, x0
li x12, 2415919056
sb x17, 1(x12)
fli.d f13, inf
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x16, -492
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x20
csrrs x13, fflags, x0
fence.i
fmadd.s f20, f13, f20, f16, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
divu x17, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -8
fcvt.d.wu f13, x19
csrrs x15, fflags, x0
fnmsub.d f15, f14, f16, f15, rtz
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x20, x17, 963
li x11, 2415919042
sh x15, 16(x11)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 8(x10)
fence.i
fsub.s f16, f16, f16, dyn
csrrs x18, fflags, x0
fcvt.s.lu f17, x16, dyn
csrrs x18, fflags, x0
fence.i
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x19, x17, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x20, x13, x13
sraiw x15, x20, 27
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x16, x16
divu x19, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f20, rtz # Post data-sensitive cleanup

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