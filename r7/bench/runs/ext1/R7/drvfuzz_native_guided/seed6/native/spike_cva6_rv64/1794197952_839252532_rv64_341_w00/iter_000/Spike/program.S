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
li x13, 0x9dcc3977fa77687a
li x14, 0x2bccfaf29df2605f
li x15, 0xba7c58cc997f47e5
li x16, 0x8df537cb5f9504cc
li x17, 0xc3a6f54cb9081261
li x18, 0x7828a70c55793d02
li x19, 0xbf0a39a824cc1072
li x20, 0x44b3da97c2353490
li x8, 0x9b3f96c15c36540b
fmv.d.x f13, x8
li x8, 0xd65695848cef04a2
fmv.d.x f14, x8
li x8, 0xb8a09b16d0bfbed5
fmv.d.x f15, x8
li x8, 0x65c25626bb906123
fmv.d.x f16, x8
li x8, 0x29310abac3629f35
fmv.d.x f17, x8
li x8, 0xafd4645dfdb6b796
fmv.d.x f18, x8
li x8, 0x807672b6856638ae
fmv.d.x f19, x8
li x8, 0xa242cf3a14fdccf9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x90d2d0778cb90091
sd x10, 0(x9)
li x10, 0x95ac6c5b7fe72a17
sd x10, 8(x9)
li x10, 0x751ad3ba3271ee59
sd x10, 16(x9)
li x10, 0x5d1f5f9c3f73faf0
sd x10, 24(x9)
li x10, 0x40ab24050e98dd7
sd x10, 32(x9)
li x10, 0x47a330127a88888d
sd x10, 40(x9)
li x10, 0x43c1ca78cd976819
sd x10, 48(x9)
li x10, 0xda88794f16d35299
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
c.ebreak
divw x18, x18, x14
li x10, 2415919047
lhu x16, 7(x10)
and x18, x18, x14
fcvt.s.wu f17, x15, rdn
csrrs x16, fflags, x0
fence.i
c.nop
sllw x19, x17, x13
fcvt.lu.s x18, f13, rup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x13, x16
fence.i
fnmsub.s f15, f17, f20, f16, dyn
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, dyn
csrrs x17, fflags, x0
li x11, 2415919067
lw x16, 3(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x17, 41
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 12(x8)
csrrci x16, dcsr, 15
fsgnjx.d f17, f18, f19
csrrs x19, fflags, x0
c.addi16sp sp, 16
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x12)
fence.i
fence ow, irw
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.d f18, f17, dyn
csrrs x16, fflags, x0
fmaxm.d f20, f16, f13
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sub x20, x14, x19
fmul.s f17, f18, f13, rmm
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 8(sp)
csrrsi x16, instret, 12
mul x18, x16, x17
fcvt.w.s x19, f13, dyn
csrrs x13, fflags, x0
li x10, 2415919034
fsw f15, 9(x10)
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x20, rne
csrrs x14, fflags, x0
c.sub x15, x15
fleq.d x14, f20, f19
csrrs x15, fflags, x0
csrrsi x16, cycle, 11
li x16, 0 # SDModel boundary_value: integer boundary operand
slliw x14, x16, 30
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x16, x19, x15
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x15, rdn
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addi x14, -7
fmul.s f15, f20, f17, rup
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.s f18, f16, f18, f13, rmm
csrrs x14, fflags, x0
fclass.d x15, f13
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f16, f14, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919048
c.ldsp x13, 16(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x20, x18, x18
li x9, 2415919056
flw f20, 0(x9)
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
sllw x17, x15, x17
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 12(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
add x17, x20, x14
fmsub.d f17, f13, f20, f20, rup
csrrs x14, fflags, x0
li x11, 2415919065
c.sw x13, 16(x11)
div x18, x18, x13
li x9, 2415919039
c.lw x13, 4(x9)
fltq.d x16, f18, f18
csrrs x19, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 6(x10)
fcvt.l.d x18, f17, dyn
csrrs x20, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
c.srli x14, 48
fmaxm.s f19, f17, f20
csrrs x16, fflags, x0
fence.i
mulw x13, x19, x17
fence.i
mulw x19, x15, x13
mulhsu x14, x17, x14
fence.i
fround.d f18, f18, dyn
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fence.i
slti x20, x15, -742
fsgnj.d f19, f20, f14
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f20, 4.0
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 176461457396509246 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8477823495687206615 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ori x18, x13, -1069
fence.i
fmaxm.d f18, f20, f20
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x20, x15
fmv.w.x f14, x14
csrrs x13, fflags, x0
li x12, 2415919070
sw x16, 4(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access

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