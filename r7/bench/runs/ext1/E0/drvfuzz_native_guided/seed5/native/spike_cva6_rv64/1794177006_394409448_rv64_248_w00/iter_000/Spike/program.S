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
li x13, 0x65980e7679be9152
li x14, 0x344d57b4a9be60b1
li x15, 0x55360cdcf8b430ce
li x16, 0x5ec6a4e34ad924d9
li x17, 0xaba18a2a8ec7e036
li x18, 0x60adf978a0c1e10e
li x19, 0x7241b52e69ac0d6d
li x20, 0x81bdd7cdadb48b7f
li x8, 0x84df5de48bc886e5
fmv.d.x f13, x8
li x8, 0x8bfb40b2fee524b7
fmv.d.x f14, x8
li x8, 0xea93de48440cad94
fmv.d.x f15, x8
li x8, 0xedb2675444b85c27
fmv.d.x f16, x8
li x8, 0x744634aaab4230e3
fmv.d.x f17, x8
li x8, 0x49a5798ece881cae
fmv.d.x f18, x8
li x8, 0xafe4c74298e19045
fmv.d.x f19, x8
li x8, 0x604d82530a1950b7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6432c9ce04430c
sd x10, 0(x9)
li x10, 0xafad6d0a0e41eb85
sd x10, 8(x9)
li x10, 0x5e9afb6dce471d83
sd x10, 16(x9)
li x10, 0xec32a3ded121c70f
sd x10, 24(x9)
li x10, 0xf9260bfa033b2d05
sd x10, 32(x9)
li x10, 0x35b3147648ba1c85
sd x10, 40(x9)
li x10, 0x4a6ba15d053ac79b
sd x10, 48(x9)
li x10, 0x8157d3ec9783a881
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
andi x17, x20, 1858
fsgnjx.d f14, f18, f15
csrrs x20, fflags, x0
divw x17, x13, x18
sraw x20, x13, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x13
mulhsu x20, x16, x20
fence.i
fadd.s f13, f17, f17, rdn
csrrs x19, fflags, x0
fmin.s f15, f13, f14
csrrs x20, fflags, x0
fence.tso
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x19
c.li x15, 5
c.or x15, x14
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 14(x10)
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x18, x16
li x12, 2415919069
sh x15, 14(x12)
fence.i
fsgnj.d f13, f16, f14
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x18, x13, x20
sllw x16, x14, x18
fleq.d x15, f15, f13
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f20, f14, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x16, f13, f19
csrrs x18, fflags, x0
c.nop
fmaxm.s f17, f20, f20
csrrs x16, fflags, x0
rem x15, x16, x14
fcvt.wu.d x16, f13, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 5845547505579853745 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4771645326585195361 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x17
csrrs x19, fflags, x0
fsgnjn.s f17, f19, f18
csrrs x14, fflags, x0
fround.s f20, f17, rtz
csrrs x14, fflags, x0
fmsub.d f20, f18, f13, f19, rtz
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x17, x17
fence.i
li x10, 2415919068
fsd f20, 9(x10)
csrrs x20, fflags, x0
fclass.d x16, f18
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x16, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
fsub.s f18, f14, f14, rtz
csrrs x18, fflags, x0
li x10, 2415919036
c.ld x14, 8(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
slt x14, x19, x18
fmax.s f18, f15, f17
csrrs x18, fflags, x0
fcvt.s.wu f16, x17, rdn
csrrs x14, fflags, x0
c.and x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
divuw x16, x13, x13
fence.i
li x9, 2415919035
flw f13, 11(x9)
csrrs x19, fflags, x0
fcvt.s.wu f19, x14, dyn
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x20, -1
feq.d x20, f15, f18
csrrs x14, fflags, x0
rem x17, x20, x19
fmin.s f20, f17, f17
csrrs x16, fflags, x0
fence.i
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 13(x10)
csrrs x20, fflags, x0
froundnx.d f15, f15, dyn
csrrs x18, fflags, x0
fminm.d f18, f19, f15
csrrs x14, fflags, x0
flt.s x19, f17, f17
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f14, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f19, 2.5
csrrs x15, fflags, x0
li x11, 2415919062
c.lw x14, 16(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
addw x14, x18, x15
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 12(x11)
srli x19, x16, 14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sub x19, x17, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x19, -1102
fltq.d x20, f20, f13
csrrs x16, fflags, x0
fli.s f18, 0x1.0p-16
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x18, x19
and x19, x17, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x20, fflags, x0
csrrci x13, mcause, 2
li x12, 2415919052
c.lw x14, 8(x12)
divuw x18, x13, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x15, x14, x20
fence.i
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x14
froundnx.d f15, f17, rmm
csrrs x20, fflags, x0
c.addi x13, -27
fli.d f20, 0x1.0p-7
csrrs x15, fflags, x0
c.li x13, -18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, rne
csrrs x17, fflags, x0
li x13, -6849781988030210001
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand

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