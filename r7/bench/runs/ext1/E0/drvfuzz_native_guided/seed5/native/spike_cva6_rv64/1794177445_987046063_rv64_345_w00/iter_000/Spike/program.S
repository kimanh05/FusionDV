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
li x13, 0xc156f71d71a2978c
li x14, 0x730440b481b264f9
li x15, 0x847c379e1218b241
li x16, 0x3bc73585a7831d18
li x17, 0x14fc50fc49f6a831
li x18, 0x53dac40da6ead377
li x19, 0xf01d7a26e623f15a
li x20, 0x3542f5d5589df25f
li x8, 0xeb4ced2f301cd0f0
fmv.d.x f13, x8
li x8, 0xb9e4bdf154977140
fmv.d.x f14, x8
li x8, 0xdc64a650988fb67d
fmv.d.x f15, x8
li x8, 0xd6bb05f7f31b7442
fmv.d.x f16, x8
li x8, 0x7487806ed202d184
fmv.d.x f17, x8
li x8, 0x25a84fd82a3f5bcd
fmv.d.x f18, x8
li x8, 0x1a5a03aaee7f9569
fmv.d.x f19, x8
li x8, 0x2eca106ced53be29
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2a2980e49c0093b
sd x10, 0(x9)
li x10, 0x71afe3da914c2e34
sd x10, 8(x9)
li x10, 0x41f249b555e97002
sd x10, 16(x9)
li x10, 0x365ccd673df75de5
sd x10, 24(x9)
li x10, 0xf1f9d9cc73e484af
sd x10, 32(x9)
li x10, 0x34cf17d5600363d5
sd x10, 40(x9)
li x10, 0x49ee7fe0fe7b0637
sd x10, 48(x9)
li x10, 0x9f785c7dfa6fb7f0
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
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x10)
andi x14, x13, 1512
li x17, 0 # SDModel boundary_value: integer boundary operand
addi x16, x17, -1471
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 17
fence.i
fcvt.s.l f14, x13, dyn
csrrs x16, fflags, x0
fcvt.s.wu f16, x18, rdn
csrrs x15, fflags, x0
fcvt.lu.d x14, f20, rdn
csrrs x19, fflags, x0
fround.s f15, f17, rtz
csrrs x16, fflags, x0
fle.d x14, f15, f14
csrrs x19, fflags, x0
fnmsub.s f19, f13, f13, f18, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f16, f20, f14
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 12(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x20
fltq.d x16, f18, f15
csrrs x16, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, rne
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x17, x15, x20
c.xor x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x18, 3574046234628489576
csrrs x19, dpc, x18
mulw x16, x15, x16
fcvtmod.w.d x18, f19, rtz
csrrs x18, fflags, x0
fle.d x14, f18, f19
csrrs x13, fflags, x0
sra x15, x20, x20
fcvtmod.w.d x16, f17, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 921970969 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1588133981 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f18, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
remuw x17, x14, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x15, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x13, x15, x14
fence.i
divw x14, x16, x19
fence.i
li x9, 2415919062
fsd f17, 11(x9)
csrrs x15, fflags, x0
c.addw x15, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xori x15, x18, -1618
li x10, 2415919069
fsw f18, 16(x10)
csrrs x20, fflags, x0
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f16, f17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sltu x13, x14, x15
fleq.s x15, f16, f18
csrrs x16, fflags, x0
froundnx.s f14, f13, rup
csrrs x17, fflags, x0
mulhu x14, x16, x14
fsub.s f14, f19, f17, rmm
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 1
c.ebreak
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x16, x19, 21
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, rne
csrrs x15, fflags, x0
li x16, 939410297832974632
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrc x20, mtval, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 7067354669853788989
csrrw x18, instret, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 61
c.sub x15, x14
c.li x20, 4
mulw x13, x14, x17
fence.i
fmsub.s f16, f16, f13, f13, dyn
csrrs x16, fflags, x0
fence.i
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x18, x16
fence.i
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.s f14, f19, f14, f19, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f16, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrsi x19, fcsr, 8
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x17, x18
fltq.s x19, f13, f13
csrrs x14, fflags, x0
li x9, 2415919041
fld f19, 0(x9)
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x17, x16, x16
fmv.w.x f17, x19
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x15, x18
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x20, x19, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x18, x17, x16
li x2, 2415919035
c.sdsp x19, 8(sp)
fence.i
fmadd.s f15, f14, f17, f17, dyn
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