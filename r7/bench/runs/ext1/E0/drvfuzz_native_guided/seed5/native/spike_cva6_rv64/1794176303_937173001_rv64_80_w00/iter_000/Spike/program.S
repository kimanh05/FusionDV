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
li x13, 0x4354585c9af529d2
li x14, 0x44cc941e9e54a4ac
li x15, 0x53f6d6c949f8e15b
li x16, 0x586daf7dee9691ff
li x17, 0x5ee9346623f4dbfe
li x18, 0x21145d8ac7ab39b5
li x19, 0xe04accea10203a48
li x20, 0xaf73af580b439f2b
li x8, 0x624d439a205d6165
fmv.d.x f13, x8
li x8, 0xe6ccfacb1e1599bd
fmv.d.x f14, x8
li x8, 0x864884d9388504fd
fmv.d.x f15, x8
li x8, 0x1b4ccf6203771b2c
fmv.d.x f16, x8
li x8, 0xca938417a0e86893
fmv.d.x f17, x8
li x8, 0xf9e7b252ed567f11
fmv.d.x f18, x8
li x8, 0x4666a9b485dc8754
fmv.d.x f19, x8
li x8, 0xf83173ed74bf2792
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8eac598db72cbad3
sd x10, 0(x9)
li x10, 0x83110afee2d11630
sd x10, 8(x9)
li x10, 0x91b5e954c079444b
sd x10, 16(x9)
li x10, 0x77f2cb2d3ae59afa
sd x10, 24(x9)
li x10, 0xa1eea9dbb72ac199
sd x10, 32(x9)
li x10, 0xea98eb394a38c583
sd x10, 40(x9)
li x10, 0xac45f2206ed841a6
sd x10, 48(x9)
li x10, 0x2fb4e8107858c20f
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
fence.i
fence.i
csrrci x20, dscratch1, 4
fcvt.s.d f20, f18, rup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.ebreak
li x9, 2415919056
c.sd x13, 16(x9)
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 4
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f20, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x13, x15, x18
fmv.d.x f19, x14
csrrs x15, fflags, x0
fcvt.s.wu f13, x13, dyn
csrrs x15, fflags, x0
c.mv x17, x17
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 6(x9)
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x18, x20, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x16, x13
fmax.s f19, f15, f13
csrrs x15, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 7(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f16, f14, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
xor x17, x16, x20
fcvt.s.w f15, x18, rne
csrrs x14, fflags, x0
fli.s f17, 2.5
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
addi x16, x15, 1869
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f19, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.w f17, x16
csrrs x15, fflags, x0
li x2, 2415919037
c.ldsp x20, 16(sp)
li x9, 2415919047
fsw f13, 7(x9)
csrrs x18, fflags, x0
fleq.s x15, f19, f18
csrrs x15, fflags, x0
fcvt.d.lu f20, x19, rne
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x20, x13
fence.i
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fclass.s x14, f16
csrrs x17, fflags, x0
fminm.d f15, f13, f13
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x16, x17, x15
c.add x16, x15
mulhsu x20, x17, x15
fence.i
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x19, x15, x13
sraw x16, x16, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.s f14, f14, f17, f17, rne
csrrs x13, fflags, x0
mulhu x16, x16, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
sraiw x16, x14, 1
divw x19, x20, x20
fence.i
froundnx.s f13, f13, rmm
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -8071824299816691358 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.mv x14, x20
c.andi x14, -1
fcvt.lu.d x19, f17, dyn
csrrs x13, fflags, x0
fcvt.w.d x16, f14, rdn
csrrs x16, fflags, x0
fnmsub.s f16, f16, f15, f19, rdn
csrrs x13, fflags, x0
fence or, ior
fence.i
fleq.s x13, f16, f14
csrrs x16, fflags, x0
c.ebreak
froundnx.d f14, f17, rne
csrrs x14, fflags, x0
fltq.d x13, f14, f14
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, -7
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x20, 1557
li x14, 1 # SDModel boundary_value: integer boundary operand
slti x20, x14, -237
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 1(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 4(sp)
fdiv.d f17, f13, f20, rmm
csrrs x14, fflags, x0
remu x14, x14, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 0(x11)
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
sltu x13, x17, x19
remu x18, x20, x18
c.srli x14, 44
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
andi x18, x18, -430
mul x17, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 13(x10)
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.s f20, f20, f18
csrrs x16, fflags, x0
fli.d f20, 1.0
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand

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