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
li x13, 0x3aac97ce1b0ec2fb
li x14, 0xed5f5e125d54a9cf
li x15, 0xf20695848fed8ffe
li x16, 0xa13f0c4874012761
li x17, 0x730cf94b61266d2e
li x18, 0x9e8aae36afff3861
li x19, 0x2e45e25d251087cd
li x20, 0x324eb50a050ab247
li x8, 0x6e99ec1dfe37b3ca
fmv.d.x f13, x8
li x8, 0x3369f622760f2f95
fmv.d.x f14, x8
li x8, 0x285e88042041f09c
fmv.d.x f15, x8
li x8, 0xa498544cc9c8453b
fmv.d.x f16, x8
li x8, 0xbbf04f7b6d23bf11
fmv.d.x f17, x8
li x8, 0xe3e8354e3de83d22
fmv.d.x f18, x8
li x8, 0x229eff9115f16de7
fmv.d.x f19, x8
li x8, 0x8af3bc04bca175f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3cc2679f670d11eb
sd x10, 0(x9)
li x10, 0x9d2d63190926aaf0
sd x10, 8(x9)
li x10, 0x4957b5be3931db16
sd x10, 16(x9)
li x10, 0xa85a2feaeea67943
sd x10, 24(x9)
li x10, 0x8245a3915e7aa10
sd x10, 32(x9)
li x10, 0xf25b17dbab06254f
sd x10, 40(x9)
li x10, 0xe2dc82d9e5d90fe6
sd x10, 48(x9)
li x10, 0x6b097a3be19eed65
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divw x20, x18, x19
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 13(x10)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulh x16, x18, x20
fsgnj.s f17, f18, f16
csrrs x13, fflags, x0
divw x15, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
divw x16, x15, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x20, x20, x18
fminm.s f20, f16, f19
csrrs x14, fflags, x0
c.and x13, x13
fence iw, i
fltq.d x18, f20, f13
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srai x17, x13, 51
fmadd.d f17, f17, f19, f19, rdn
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
addiw x16, x19, -620
mulhsu x15, x15, x13
fence.i
fli.s f13, 256.0
csrrs x17, fflags, x0
li x11, 2415919067
fsw f16, 5(x11)
csrrs x16, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 14(x11)
flt.d x15, f20, f16
csrrs x18, fflags, x0
li x9, 2415919068
ld x15, 8(x9)
fsgnjx.s f16, f20, f14
csrrs x20, fflags, x0
c.andi x15, -23
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f17, f13, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
add x15, x18, x13
fli.s f19, 0x1.0p-3
csrrs x13, fflags, x0
fence or, ior
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
c.and x15, x13
srl x15, x19, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x14, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x20, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x13, x18
fdiv.s f18, f14, f16, rmm
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x14, x16, x15
fclass.d x19, f18
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x15, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.lui x16, 0xc
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 9
fcvt.s.lu f13, x19, rup
csrrs x16, fflags, x0
csrrwi x19, fcsr, 22
li x9, 2415919055
lhu x13, 2(x9)
feq.s x18, f20, f14
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
flt.d x17, f20, f14
csrrs x13, fflags, x0
fleq.d x15, f17, f20
csrrs x19, fflags, x0
csrrsi x16, frm, 19
fltq.s x19, f14, f15
csrrs x18, fflags, x0
remu x15, x20, x13
fence.i
c.ebreak
remu x15, x16, x19
lui x20, 290816
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x15, fflags, x0
c.addiw x16, -15
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 13(x9)
csrrs x15, fflags, x0
fence.i
c.srli x15, 16
fleq.s x16, f13, f19
csrrs x16, fflags, x0
fmaxm.d f17, f15, f19
csrrs x15, fflags, x0
c.addi x19, -2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x19, x16, 678
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fence.i
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x14, x18
fmaxm.d f16, f15, f16
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x14, 4002466705853027895
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x13, cycle, x14
fence.tso
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 7(x8)
fround.s f17, f20, dyn
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
remuw x19, x17, x18
li x9, 2415919046
c.sw x13, 4(x9)
li x8, 2415919059
c.ld x15, 0(x8)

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