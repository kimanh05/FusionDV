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
li x13, 0x38d1aad3f52b275b
li x14, 0x70c3f9b50bbcf58
li x15, 0x3b801af5b05c3c98
li x16, 0xd4a018d5c998b43d
li x17, 0x5297d9fd7f63021a
li x18, 0x9ebd404b43d4cead
li x19, 0x30fd81a15228a4c4
li x20, 0x5a1373167dbaf88e
li x8, 0x1f49a28a086ece6c
fmv.d.x f13, x8
li x8, 0xe813c720368ae639
fmv.d.x f14, x8
li x8, 0x1bde27dd6d9f8a99
fmv.d.x f15, x8
li x8, 0xf0b44129d9e54f84
fmv.d.x f16, x8
li x8, 0xe94ca0c7106fa9a
fmv.d.x f17, x8
li x8, 0x78996f159a9b288c
fmv.d.x f18, x8
li x8, 0xe8acd042aa7ee187
fmv.d.x f19, x8
li x8, 0x7915e8a3db99699d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb6f235b8526cf5be
sd x10, 0(x9)
li x10, 0xae890ec16e97324d
sd x10, 8(x9)
li x10, 0xb8f2e4caae094950
sd x10, 16(x9)
li x10, 0x298f1f601e8a26c
sd x10, 24(x9)
li x10, 0x4736acc9f6d6d60
sd x10, 32(x9)
li x10, 0x94528549761ccab0
sd x10, 40(x9)
li x10, 0x2db4409b99431164
sd x10, 48(x9)
li x10, 0xf86af87e319ceb4f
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
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x17, x15, 1693
fcvt.s.l f20, x14, dyn
csrrs x15, fflags, x0
fltq.s x17, f15, f20
csrrs x19, fflags, x0
c.li x13, 26
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
mulw x18, x15, x15
fence.i
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 9(x9)
fence.i
fmaxm.d f15, f14, f19
csrrs x18, fflags, x0
li x8, 2415919034
sw x20, 16(x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x19, rmm
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
fcvt.l.d x17, f20, rtz
csrrs x14, fflags, x0
fdiv.d f17, f14, f19, rdn
csrrs x18, fflags, x0
c.add x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x18, 131072
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 1(x8)
csrrs x17, fflags, x0
subw x18, x18, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x13
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x15, x18
fminm.d f18, f15, f18
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
andi x14, x15, -621
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.and x14, x13
c.addi16sp sp, 16
li x17, -1 # SDModel boundary_value: integer boundary operand
slli x19, x17, 29
remw x16, x17, x15
fnmsub.s f16, f14, f20, f15, dyn
csrrs x13, fflags, x0
mulhsu x16, x13, x18
fadd.d f16, f20, f13, dyn
csrrs x17, fflags, x0
mulhu x18, x18, x15
addi x16, x18, -952
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f16, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 4(sp)
fcvt.d.w f20, x17
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
flt.s x17, f16, f16
csrrs x14, fflags, x0
fnmadd.d f17, f18, f14, f16, dyn
csrrs x15, fflags, x0
xor x20, x20, x17
fminm.d f20, f17, f14
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x18, x16, x16
or x16, x15, x18
li x10, 2415919059
lb x19, 5(x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, dyn
csrrs x18, fflags, x0
c.srli x13, 56
fence.i
sltiu x13, x19, 297
li x18, 1961701893712540304
csrrw x13, time, x18
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x13, x13
li x17, 4427923432937091790
csrrs x16, time, x17
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x14, x15, x14
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x11)
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x15, x13
fmv.d.x f13, x14
csrrs x13, fflags, x0
fence.i
li x14, -6517939359929744226
csrrw x13, mtval2, x14
fmul.s f17, f16, f18, dyn
csrrs x19, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 142896141667343470 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 5687530345417764592 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f13, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x19, x15, x17
li x8, 2415919036
lhu x17, 16(x8)
fence.i
div x17, x17, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x14, rdn
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x14, x13, 83
fence.i
fsqrt.s f17, f14, rdn
csrrs x15, fflags, x0
fadd.s f15, f20, f17, rdn
csrrs x14, fflags, x0
fcvt.wu.s x15, f13, rtz
csrrs x14, fflags, x0
xori x19, x19, -682
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x14, rmm
csrrs x16, fflags, x0
csrrwi x16, dscratch0, 20
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 1(x10)
c.lui x17, 0xffff0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x20, mtval, 17
flt.s x16, f13, f17
csrrs x17, fflags, x0
fdiv.d f16, f17, f16, rup
csrrs x19, fflags, x0
fltq.s x17, f17, f16
csrrs x20, fflags, x0
fence.i
c.srli x14, 60
mul x17, x19, x19
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fleq.s x13, f18, f15
csrrs x13, fflags, x0
mul x15, x13, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 34
fmax.s f17, f17, f16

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