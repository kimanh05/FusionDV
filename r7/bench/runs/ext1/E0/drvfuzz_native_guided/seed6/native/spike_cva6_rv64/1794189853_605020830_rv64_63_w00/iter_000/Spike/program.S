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
li x13, 0x4881ca39d23253a9
li x14, 0x1e91c3a78ba13282
li x15, 0xb13f965cf292a63c
li x16, 0x795ef7632677a91e
li x17, 0xf9e84a1d457e2ae6
li x18, 0xc8b386a4b807f13f
li x19, 0x86be3ccafd0007b4
li x20, 0x87ce0b842e9b9be
li x8, 0xc075ecf143bca58b
fmv.d.x f13, x8
li x8, 0xc8a17b4b99d607af
fmv.d.x f14, x8
li x8, 0x6a51c2af89da32b9
fmv.d.x f15, x8
li x8, 0x95effe8f76835805
fmv.d.x f16, x8
li x8, 0xa1acbc2c44e6038d
fmv.d.x f17, x8
li x8, 0x5b15427e97d48995
fmv.d.x f18, x8
li x8, 0x77833ae0b831ffeb
fmv.d.x f19, x8
li x8, 0x2bd9b071d5880a4d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xed5e569c40186251
sd x10, 0(x9)
li x10, 0x93d98f767b0f610d
sd x10, 8(x9)
li x10, 0x8ecc9c7e4a2bae52
sd x10, 16(x9)
li x10, 0x74ce5609846d6cd9
sd x10, 24(x9)
li x10, 0x94d96aed56d7268
sd x10, 32(x9)
li x10, 0x9f4e097f34a67930
sd x10, 40(x9)
li x10, 0x6fb264331ceadaf7
sd x10, 48(x9)
li x10, 0x3c1a56da003feba0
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
rem x19, x15, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x18, x18
fleq.d x16, f20, f18
csrrs x13, fflags, x0
fcvt.d.wu f18, x15
csrrs x17, fflags, x0
fence.i
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, rmm
csrrs x16, fflags, x0
froundnx.s f20, f14, rtz
csrrs x18, fflags, x0
fence.i
fmul.d f17, f17, f16, rup
csrrs x13, fflags, x0
c.mv x13, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
slt x20, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x14, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
remu x14, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919056
c.sd x14, 8(x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x20, x18, -1359
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x20, x15, 291
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, rup
csrrs x15, fflags, x0
fli.d f13, min
csrrs x19, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.mv x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f15, f20, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.s x19, f14, rtz
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x16, dyn
csrrs x17, fflags, x0
li x11, 2415919056
fld f14, 15(x11)
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x15, x19
c.andi x14, 6
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
fli.d f19, 1.75
csrrs x13, fflags, x0
c.lui x16, 0x4
addiw x13, x19, -556
c.mv x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.s f20, f13, f17, f15, rup
csrrs x18, fflags, x0
fsgnjx.s f13, f15, f19
csrrs x15, fflags, x0
remuw x18, x19, x20
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x19, x13
li x14, 6042076890119249380
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x13, dpc, x14
li x15, 18
csrrw x17, fcsr, x15
fmv.x.w x16, f16
csrrs x17, fflags, x0
feq.s x16, f15, f13
csrrs x16, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 4(x11)
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fcvt.lu.d x13, f17, dyn
csrrs x16, fflags, x0
fsgnjn.d f16, f17, f20
csrrs x17, fflags, x0
c.and x13, x14
mulw x18, x19, x20
mulhu x20, x17, x20
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 4(sp)
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 3(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
divw x15, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.s f15, f16, rtz
csrrs x15, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 12(x11)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
fence.i
fence.i
fminm.s f15, f13, f13
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 26
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x17, x16
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addi x16, 5
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.l f19, x16, dyn
csrrs x17, fflags, x0
fence.i
li x11, 2415919063
c.sd x13, 8(x11)
fcvt.d.w f20, x13
csrrs x19, fflags, x0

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