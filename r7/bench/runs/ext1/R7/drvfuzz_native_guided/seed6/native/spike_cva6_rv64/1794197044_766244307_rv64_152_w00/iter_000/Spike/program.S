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
li x13, 0xa8e38f27351aa55f
li x14, 0xa4850a63ced6f469
li x15, 0xdb02a698b54b3cd8
li x16, 0x737aa30ff1e16124
li x17, 0x1fd2ab6120448154
li x18, 0x51c1ff4d20dda92c
li x19, 0xd2993e6df78685fb
li x20, 0x7670f16a69618e3b
li x8, 0x7c54a81f235ea1b
fmv.d.x f13, x8
li x8, 0x66998a70d4f55d05
fmv.d.x f14, x8
li x8, 0xc55da06958ea34d3
fmv.d.x f15, x8
li x8, 0xfd3c1745af148f83
fmv.d.x f16, x8
li x8, 0x2ef4f25c13fbbb47
fmv.d.x f17, x8
li x8, 0xe5b252cb7b5591ab
fmv.d.x f18, x8
li x8, 0x9d310f8424276677
fmv.d.x f19, x8
li x8, 0xdac3991f59806dd7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9a46ef4984060d6e
sd x10, 0(x9)
li x10, 0xeb5d7305a1b5c193
sd x10, 8(x9)
li x10, 0x3016261293942cf3
sd x10, 16(x9)
li x10, 0xe0edc44f279ff8a7
sd x10, 24(x9)
li x10, 0x24886b2159ccd474
sd x10, 32(x9)
li x10, 0xea35eb3bcbee9797
sd x10, 40(x9)
li x10, 0x798919e49c5b80ea
sd x10, 48(x9)
li x10, 0xc3b2aa904886a25c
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
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -8219762111291063459 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 7340021540244311068 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f13, f20, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919058
sb x19, 0(x12)
fence.i
fcvt.s.d f18, f20, dyn
csrrs x18, fflags, x0
li x17, 6194276731250027365
csrrw x20, time, x17
li x20, 8202052401293002620
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x13, dpc, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x15, x17, x20
li x10, 2415919039
c.lw x13, 8(x10)
fcvt.d.lu f15, x15, rmm
csrrs x15, fflags, x0
fence.i
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x13
mulw x19, x16, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x20
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x16, x15
sraiw x17, x15, 4
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 1(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sltu x17, x19, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, rne
csrrs x17, fflags, x0
li x2, 2415919050
c.sdsp x18, 8(sp)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x19, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x20, 1
fmaxm.d f13, f18, f20
csrrs x16, fflags, x0
remu x14, x15, x14
froundnx.d f20, f16, dyn
csrrs x19, fflags, x0
fltq.s x18, f19, f17
csrrs x18, fflags, x0
fmsub.s f17, f15, f13, f13, rne
csrrs x14, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x16, rtz
csrrs x19, fflags, x0
addiw x13, x16, -347
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x15, x17
fli.d f19, 4.0
csrrs x19, fflags, x0
c.srli x15, 35
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, 2010
fence.i
c.nop
fcvt.d.s f13, f19
csrrs x19, fflags, x0
fmax.s f16, f15, f15
csrrs x19, fflags, x0
c.lui x18, 0xffff7
fltq.d x17, f20, f13
csrrs x16, fflags, x0
fcvt.s.wu f15, x18, dyn
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x17, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x13, x17
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
li x8, 2415919068
lwu x15, 12(x8)
divuw x15, x20, x20
c.slli x13, 21
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x20
srli x14, x14, 15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.l f15, x14, dyn
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
fence.i
li x12, 2415919047
c.sd x15, 0(x12)
sllw x15, x19, x20
fround.d f17, f13, rmm
csrrs x16, fflags, x0
addiw x19, x16, -1369
fclass.s x15, f20
csrrs x20, fflags, x0
fle.s x17, f18, f16
csrrs x19, fflags, x0
fsub.s f20, f13, f16, dyn
csrrs x20, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 14(x8)
subw x13, x20, x18
fmaxm.d f15, f14, f17
csrrs x20, fflags, x0
fnmadd.d f14, f16, f20, f20, dyn
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, dyn
csrrs x19, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x13, x20, 531
fnmadd.s f16, f13, f18, f18, rtz
csrrs x19, fflags, x0
fence.i
sltu x18, x17, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x16, dyn
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x18
csrrs x14, fflags, x0
sraw x16, x20, x20
divuw x20, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.w x19, f18
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x20, x14
fnmadd.d f20, f16, f19, f19, rup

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