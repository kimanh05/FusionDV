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
li x13, 0x9c222a984f6a14d8
li x14, 0xf96dde3a4a164838
li x15, 0xa74ddcccb41939a8
li x16, 0x852560c92677a3de
li x17, 0x50f480d286b09d74
li x18, 0x8cb9e42daa1a253a
li x19, 0x7196c838ed48166f
li x20, 0xe9eaaaaa901bdb83
li x8, 0xec6815a0a4e416e4
fmv.d.x f13, x8
li x8, 0xfd73f24a811f735
fmv.d.x f14, x8
li x8, 0x5a8d45cba060fa9b
fmv.d.x f15, x8
li x8, 0x576d0c8c9df57b5e
fmv.d.x f16, x8
li x8, 0xf82f99dfccbef4ca
fmv.d.x f17, x8
li x8, 0x38398b9c770208fc
fmv.d.x f18, x8
li x8, 0xa5de0e99833b2b0f
fmv.d.x f19, x8
li x8, 0x6a26c062eab21ad7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb77a9fc0c197aa62
sd x10, 0(x9)
li x10, 0x271cbf10b21ed34f
sd x10, 8(x9)
li x10, 0xa739d6c26813fb1b
sd x10, 16(x9)
li x10, 0x92d669df6e09e176
sd x10, 24(x9)
li x10, 0x5031327c92a1a50b
sd x10, 32(x9)
li x10, 0xca19fa23968adc85
sd x10, 40(x9)
li x10, 0x3d93257ac8ad7de5
sd x10, 48(x9)
li x10, 0xdbee706995bcc06d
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
c.lui x14, 0xfffe1
fle.d x17, f18, f13
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x19, x17, x18
froundnx.d f19, f13, rmm
csrrs x18, fflags, x0
li x12, 2415919039
c.lw x13, 8(x12)
remu x19, x14, x14
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x12)
fmsub.d f19, f16, f13, f19, rup
csrrs x18, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, dyn
csrrs x18, fflags, x0
fence.i
li x10, 2415919036
lhu x17, 9(x10)
c.addw x14, x14
fence.i
fence.i
fence.i
fmadd.d f14, f20, f14, f14, rne
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x19, x19
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
c.mv x13, x16
fmaxm.s f14, f15, f18
csrrs x15, fflags, x0
c.nop
mulhu x19, x15, x19
li x19, 1962949900525199527
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x16, mscratch, x19
csrrsi x20, instret, 26
li x8, 2415919059
lbu x14, 8(x8)
fltq.s x19, f14, f18
csrrs x18, fflags, x0
c.sub x13, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x13, x18, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x19, dyn
csrrs x18, fflags, x0
fence.i
srai x14, x20, 4
fsgnjn.s f20, f17, f19
csrrs x17, fflags, x0
fsqrt.d f20, f16, rmm
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x20, x19, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x12)
rem x15, x19, x13
csrrsi x15, fflags, 11
froundnx.s f15, f17, dyn
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x19
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f14, f15, f14
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f18, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x19, x17, x15
feq.s x14, f17, f13
csrrs x19, fflags, x0
or x19, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x19, f13, f13
csrrs x14, fflags, x0
fmul.d f19, f14, f14, rne
csrrs x20, fflags, x0
c.nop
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x19, x13, 18
fence.i
fround.s f19, f14, rmm
csrrs x15, fflags, x0
li x9, 2415919051
lwu x17, 9(x9)
fcvt.lu.s x15, f15, rdn
csrrs x18, fflags, x0
xor x17, x14, x17
mul x18, x17, x13
fence.i
fsgnj.s f14, f13, f17
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 8(sp)
c.nop
fmv.w.x f16, x17
csrrs x20, fflags, x0
divu x16, x19, x16
fleq.s x14, f18, f14
csrrs x18, fflags, x0
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x19, x14
fcvt.s.d f18, f18, dyn
csrrs x20, fflags, x0
fmaxm.s f19, f17, f19
csrrs x18, fflags, x0
li x8, 2415919040
c.lw x14, 16(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 3(x12)
fmax.d f17, f18, f17
csrrs x14, fflags, x0
csrrsi x15, dcsr, 17
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x17, x17
c.addiw x20, -17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.s f18, f18, f18, f16, dyn
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x16, 29
fcvt.wu.d x17, f15, rmm
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x18
fmax.d f15, f13, f14
csrrs x19, fflags, x0
fence ow, rw
fminm.s f13, f13, f14
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x20, x18, 512
li x2, 2415919036
c.lwsp x18, 0(sp)
fmul.d f16, f16, f15, dyn
csrrs x14, fflags, x0
fcvt.d.s f16, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0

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