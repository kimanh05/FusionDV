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
li x13, 0xca7663e4cf2d7848
li x14, 0xbe37164baffb93e9
li x15, 0xc8b6cac3958bf2b4
li x16, 0x3d3dce13bd9ebe64
li x17, 0x82c522f3aa28e428
li x18, 0x8b553a93ac168b16
li x19, 0xd1b9ff706bb0909a
li x20, 0xbc1d2561aadd4580
li x8, 0xebaccb978ef32e83
fmv.d.x f13, x8
li x8, 0xe649cf30b95b9d7e
fmv.d.x f14, x8
li x8, 0x6f8812a56bd772ef
fmv.d.x f15, x8
li x8, 0x10bdabdc3b5d9888
fmv.d.x f16, x8
li x8, 0x72689bfb649664cd
fmv.d.x f17, x8
li x8, 0x769822e7515bd454
fmv.d.x f18, x8
li x8, 0x27df6f6962fc7f34
fmv.d.x f19, x8
li x8, 0x31c54839b668b3a6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa204955aadf5130c
sd x10, 0(x9)
li x10, 0x1a4d70d7a2b17279
sd x10, 8(x9)
li x10, 0x70319ce2ad0161bc
sd x10, 16(x9)
li x10, 0x55b8a9a2da8bccbd
sd x10, 24(x9)
li x10, 0x733a7317b0e528d5
sd x10, 32(x9)
li x10, 0x598f5e16e850ed83
sd x10, 40(x9)
li x10, 0xa53e972002dab5b
sd x10, 48(x9)
li x10, 0x6762ff69d746837c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x9, 2415919048
lbu x13, 15(x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x20, x17
li x11, 2415919052
lbu x18, 12(x11)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x14, x20
li x18, 8399802076048025701
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x15, mscratch, x18
li x2, 2415919071
c.swsp x20, 0(sp)
fsgnj.s f19, f13, f19
csrrs x16, fflags, x0
remw x15, x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 16(x11)
csrrs x14, fflags, x0
fminm.d f19, f15, f14
csrrs x15, fflags, x0
fence.i
fmin.d f20, f17, f14
csrrs x15, fflags, x0
fmax.s f19, f19, f13
csrrs x18, fflags, x0
fence.i
fcvt.d.w f17, x19
csrrs x20, fflags, x0
remu x15, x13, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x13, x16
csrrsi x16, time, 5
fli.s f19, 4.0
csrrs x20, fflags, x0
c.xor x15, x14
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x16, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
c.addi16sp sp, 16
fadd.d f18, f15, f20, rdn
csrrs x18, fflags, x0
c.or x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
sltu x14, x20, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
andi x18, x15, 1903
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x18, x19
fsgnjx.d f15, f19, f17
csrrs x17, fflags, x0
li x19, 17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x14, mcause, x19
fsgnjx.s f17, f17, f15
csrrs x13, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x16, x19
li x16, 28
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrc x18, mcause, x16
addi x17, x17, 1707
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x12)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
andi x13, x17, 1843
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
srl x15, x20, x20
fmin.s f15, f15, f20
csrrs x15, fflags, x0
fcvt.lu.d x13, f19, rne
csrrs x13, fflags, x0
fence.i
divw x15, x19, x15
fsgnj.s f15, f13, f14
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.s f19, f17, f17, f17, dyn
csrrs x14, fflags, x0
fence.i
addw x14, x14, x19
c.add x18, x20
sraiw x13, x14, 8
li x2, 2415919053
c.ldsp x15, 16(sp)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slt x16, x19, x19
fli.d f16, 0x1.0p-15
csrrs x17, fflags, x0
fmv.x.d x17, f13
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -8727674995789813455 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4148996624040720183 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f16, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.s f15, f19, f20
csrrs x13, fflags, x0
fence.i
c.li x20, -14
fsgnjn.d f15, f19, f17
csrrs x13, fflags, x0
c.lui x14, 0x5
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 5(x11)
csrrs x18, fflags, x0
fence.i
xori x19, x13, 99
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x15
li x8, 2415919054
sw x16, 1(x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x13, x19
c.slli x20, 32
fmul.s f20, f17, f20, rup
csrrs x17, fflags, x0
fmul.s f15, f20, f13, rdn
csrrs x15, fflags, x0
fle.d x13, f17, f17
csrrs x13, fflags, x0
csrrci x14, cycle, 20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 552490645 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3800413270 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f20, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919054
c.sdsp x19, 16(sp)
fmv.x.d x14, f20
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divuw x17, x13, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
or x13, x14, x13
fence.i
fcvt.wu.s x18, f16, rne
csrrs x13, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x8)
li x10, 2415919061
ld x19, 3(x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x14
fltq.d x15, f14, f14
csrrs x13, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f20, f14, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrwi x15, fflags, 11
fsgnjn.d f17, f20, f14
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x17, x19, x20
fsgnjn.d f17, f18, f13
csrrs x16, fflags, x0
c.add x19, x14
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 1(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f14, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.xor x13, x14
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x13, x19
c.ebreak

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