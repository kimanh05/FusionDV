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
li x13, 0x7d0afd3e16860690
li x14, 0x48a82a1becb190b4
li x15, 0x5aa9e20d26f6fca7
li x16, 0x9dd7f9a2d55159a7
li x17, 0x427510d7c2ec3953
li x18, 0x5a257258c93fb352
li x19, 0xe8afd90521b47078
li x20, 0x395de5c0958c3fd7
li x8, 0xc6cb19a89770b6d3
fmv.d.x f13, x8
li x8, 0xb757572d235e8f8
fmv.d.x f14, x8
li x8, 0x2e4060afe414ea0b
fmv.d.x f15, x8
li x8, 0x16927fd43bc19aa2
fmv.d.x f16, x8
li x8, 0x88df49642c3aa645
fmv.d.x f17, x8
li x8, 0x32ee9916ee003d7f
fmv.d.x f18, x8
li x8, 0x29a3503fccb27d89
fmv.d.x f19, x8
li x8, 0xd1d83bf228c8315
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8201b9529115680a
sd x10, 0(x9)
li x10, 0x3a60d35db93e280d
sd x10, 8(x9)
li x10, 0xc9e8a3fc0fe3fded
sd x10, 16(x9)
li x10, 0xdc07b2accb7d16d7
sd x10, 24(x9)
li x10, 0x5c9a3a7543f5c74f
sd x10, 32(x9)
li x10, 0xbfc80c37a5a6dd81
sd x10, 40(x9)
li x10, 0x55e59f29370a3d0b
sd x10, 48(x9)
li x10, 0xd23354538053918a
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
fli.d f20, 0x1.0p-15
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x17
fence.i
fence.i
rem x14, x15, x16
fence.i
fence.i
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x18, x19
c.xor x14, x15
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
fcvt.s.l f15, x19, dyn
csrrs x17, fflags, x0
divw x17, x13, x19
fnmsub.s f14, f16, f19, f14, rup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.d f18, f20, rup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f20, f16, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x15, x18
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 11(x12)
csrrs x15, fflags, x0
flt.s x16, f16, f19
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x16, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x19, x17, 6
c.andi x14, -7
li x16, 1 # SDModel boundary_value: integer boundary operand
srli x18, x16, 10
fsgnjx.d f16, f16, f16
csrrs x17, fflags, x0
fsub.s f17, f19, f18, dyn
csrrs x16, fflags, x0
fltq.d x15, f18, f14
csrrs x14, fflags, x0
fsgnjn.d f17, f14, f15
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sra x18, x13, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x14, x16, 7
fmax.d f17, f20, f18
csrrs x15, fflags, x0
c.andi x13, 14
fence.i
fmadd.d f17, f20, f20, f15, rup
csrrs x15, fflags, x0
li x9, 2415919055
sw x15, 12(x9)
fcvt.s.l f18, x14, rdn
csrrs x17, fflags, x0
remuw x16, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x11)
c.lui x19, 0x1b
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x19
fcvt.s.d f18, f14, rtz
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 39
froundnx.d f15, f20, dyn
csrrs x15, fflags, x0
fcvt.d.wu f15, x17
csrrs x16, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 7(x11)
csrrs x14, fflags, x0
fclass.s x13, f16
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x15, x19, x20
lui x13, 479232
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
slti x20, x18, 1301
li x20, -4621415480848343164
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x20, dscratch1, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -30
c.mv x20, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f17, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 62
fmsub.s f20, f15, f16, f13, rdn
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 53
csrrci x19, cycle, 6
fence.i
fmul.s f16, f20, f19, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f13, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
div x17, x17, x19
fnmsub.d f15, f20, f16, f15, rup
csrrs x14, fflags, x0
c.srli x13, 20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x18, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 0(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.s f18, f20, rne
csrrs x13, fflags, x0
sraiw x13, x16, 23
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x18, x19
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x20, x15, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fround.d f16, f17, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f15, f16, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x10)
xori x18, x14, -208
c.li x16, -14
li x14, 1 # SDModel boundary_value: integer boundary operand
add x14, x14, x14
fcvt.s.l f17, x20, dyn
csrrs x20, fflags, x0
fcvt.s.d f14, f14, rmm
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup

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