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
li x13, 0x5a16410788149ee
li x14, 0x9f7555b3dd6388e8
li x15, 0x6769aee3fbe03be5
li x16, 0x51242f972046882
li x17, 0x24e89af4ca501ce3
li x18, 0xcf5092c8c0373d13
li x19, 0x2f805afc89166037
li x20, 0x1b866b39b60b7dac
li x8, 0xb705e85f06cfbe02
fmv.d.x f13, x8
li x8, 0xcb7c5c821bde098f
fmv.d.x f14, x8
li x8, 0x5caa18dc77a596bd
fmv.d.x f15, x8
li x8, 0xaf629f9de4eb508c
fmv.d.x f16, x8
li x8, 0x64db5904575de68
fmv.d.x f17, x8
li x8, 0x23795ef3704be7f9
fmv.d.x f18, x8
li x8, 0x32be7f6db9305328
fmv.d.x f19, x8
li x8, 0x925e6bde1373c3e4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8c2429ac0a151800
sd x10, 0(x9)
li x10, 0xce692768381f298
sd x10, 8(x9)
li x10, 0x7a6dc6230ef0b90d
sd x10, 16(x9)
li x10, 0xcdc8356d60a84a4a
sd x10, 24(x9)
li x10, 0x6bc71df85b64cc07
sd x10, 32(x9)
li x10, 0x6d2fef031a4b28ff
sd x10, 40(x9)
li x10, 0xb38c85a6495b0851
sd x10, 48(x9)
li x10, 0x6d8d1a4dc344c1b5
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.s f16, f16, f16
csrrs x14, fflags, x0
fence.i
sllw x19, x16, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
andi x14, x13, -1671
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fcvt.l.d x16, f16, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x16, mtval2, 4
fcvt.s.wu f13, x20, dyn
csrrs x19, fflags, x0
fmaxm.s f17, f18, f18
csrrs x17, fflags, x0
fence.i
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x11)
li x8, 2415919043
lw x16, 9(x8)
divw x20, x19, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x13, -11
c.lui x16, 0xffff0
fence.i
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
mulh x16, x13, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x18
csrrs x14, fflags, x0
fdiv.d f15, f15, f17, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f20, f15, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919066
c.lwsp x14, 12(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x16, x14
fsqrt.s f16, f20, dyn
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x18, x19, x20
li x18, 5516449991447958084
csrrs x17, dpc, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sra x16, x17, x13
fmsub.d f20, f19, f13, f20, dyn
csrrs x20, fflags, x0
c.addiw x19, 27
fminm.s f16, f18, f17
csrrs x18, fflags, x0
li x9, 2415919038
fsw f17, 12(x9)
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xori x17, x18, -679
fence.i
remu x15, x15, x13
fsgnjx.s f19, f15, f18
csrrs x14, fflags, x0
li x12, 2415919069
c.ld x15, 16(x12)
c.lui x19, 0xfffe1
mulhsu x14, x13, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
div x15, x15, x18
fsgnj.d f14, f19, f16
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f20, f15, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhu x15, x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f16, f17, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919062
c.sd x14, 8(x8)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f18, f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x18, x19
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 7(x9)
fmaxm.s f17, f20, f15
csrrs x15, fflags, x0
fcvt.d.wu f20, x14
csrrs x19, fflags, x0
fadd.s f14, f17, f13, rne
csrrs x14, fflags, x0
slliw x17, x20, 27
li x13, 4980526412787106384
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x13, mscratch, x13
fence.i
fcvt.wu.d x13, f17, rmm
csrrs x17, fflags, x0
fence.i
fcvt.lu.d x20, f20, dyn
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
fminm.d f13, f17, f15
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
ori x13, x14, 937
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x18, x15
and x19, x15, x16
fence.i
fltq.s x20, f14, f18
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, -32
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x15, x14, 23
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mul x16, x18, x15
sub x17, x17, x13
flt.d x14, f17, f20
csrrs x17, fflags, x0
csrrsi x15, dpc, 9
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0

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