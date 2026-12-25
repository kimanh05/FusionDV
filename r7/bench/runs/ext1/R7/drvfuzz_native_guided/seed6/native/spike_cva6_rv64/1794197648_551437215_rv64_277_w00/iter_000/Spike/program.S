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
li x13, 0xcc8f378014e01072
li x14, 0x1c60fb4987320d3f
li x15, 0xea398b9adf0fefc1
li x16, 0x969339a2a05b6b81
li x17, 0x2d8a5eaa750ed1af
li x18, 0x2731793f8a9780c4
li x19, 0x1594f789452715f3
li x20, 0x93c15a59e6a700ea
li x8, 0xded42268b520d2f7
fmv.d.x f13, x8
li x8, 0x2bbd5130b3b97210
fmv.d.x f14, x8
li x8, 0xd308be89d3a45515
fmv.d.x f15, x8
li x8, 0xa7a15eb04cdca594
fmv.d.x f16, x8
li x8, 0x4c95cc70512209c2
fmv.d.x f17, x8
li x8, 0xf11ac6d9c8704db1
fmv.d.x f18, x8
li x8, 0x95c87b5957963589
fmv.d.x f19, x8
li x8, 0x88313c0d2133bf68
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdf7846e5d3b5f18a
sd x10, 0(x9)
li x10, 0xe387da071013f459
sd x10, 8(x9)
li x10, 0x9724b6b898aecb58
sd x10, 16(x9)
li x10, 0x81da159ec53a1180
sd x10, 24(x9)
li x10, 0xe8ba2771e0166d16
sd x10, 32(x9)
li x10, 0x1a2cda560b1d62cf
sd x10, 40(x9)
li x10, 0xe7011564cdc5126f
sd x10, 48(x9)
li x10, 0xc8228c40857001e3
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
fsgnjx.d f18, f14, f14
csrrs x19, fflags, x0
fsgnjn.s f16, f18, f15
csrrs x20, fflags, x0
li x8, 2415919039
sd x18, 13(x8)
fmadd.d f15, f14, f14, f14, rdn
csrrs x17, fflags, x0
c.ebreak
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x18, x20, x14
fcvt.wu.s x18, f15, rup
csrrs x13, fflags, x0
fcvt.s.wu f14, x16, rne
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 4(x8)
csrrs x17, fflags, x0
li x2, 2415919051
c.lwsp x13, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f20, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x14, x16, x19
mulw x15, x18, x19
srl x14, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f18, f18, f15, f17, rtz
csrrs x16, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3806689836 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3529476040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f19, f19, f15
csrrs x14, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x17, x20
addiw x18, x17, -1708
fleq.s x15, f14, f17
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x15, fflags, x0
fence.i
fence.i
sraiw x14, x19, 27
li x2, 2415919063
c.ldsp x16, 16(sp)
remuw x17, x17, x18
div x19, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x16, cycle, 21
c.mv x13, x18
fcvt.s.wu f13, x16, rmm
csrrs x20, fflags, x0
fmul.d f13, f15, f19, rtz
csrrs x17, fflags, x0
li x12, 2415919045
flw f20, 16(x12)
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, dyn
csrrs x19, fflags, x0
csrrwi x13, mcause, 3
li x14, -1 # SDModel boundary_value: integer boundary operand
slt x20, x14, x19
mulhsu x13, x17, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, dyn
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 12(x12)
fdiv.s f15, f13, f16, dyn
csrrs x15, fflags, x0
fcvt.s.lu f14, x13, rup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x16
c.nop
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x20, dyn
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x14, dyn
csrrs x17, fflags, x0
fence.i
remuw x19, x18, x14
c.mv x15, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x17
csrrs x18, fflags, x0
fcvt.s.lu f13, x17, rmm
csrrs x14, fflags, x0
lui x17, 28672
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x16, x14
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 14(x9)
lui x18, 856064
li x2, 2415919034
c.swsp x20, 8(sp)
c.xor x14, x13
mul x19, x15, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x16, x19
fle.d x16, f17, f15
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.d f16, f20, f13, dyn
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x17, x15, x16
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, dyn
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x18, 6
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fence.i
fmv.x.d x15, f16
csrrs x19, fflags, x0
fcvtmod.w.d x15, f14, rtz
csrrs x20, fflags, x0
fence.i
c.slli x17, 53
c.or x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addiw x20, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
or x14, x17, x15
fclass.s x16, f20
csrrs x13, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access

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