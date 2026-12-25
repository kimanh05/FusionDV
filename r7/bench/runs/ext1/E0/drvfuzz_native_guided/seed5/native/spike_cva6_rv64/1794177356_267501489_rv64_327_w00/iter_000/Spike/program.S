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
li x13, 0x7ab0b578bca20d9a
li x14, 0x32de3c37c7990b5e
li x15, 0xd120def4752d480
li x16, 0xad9a6cd72e78ca8a
li x17, 0xf598833f19171000
li x18, 0x248b27d0151cd3a4
li x19, 0x29cc21cffc4d5398
li x20, 0x1d55cffc0c72cafa
li x8, 0x29df03345c8bccf7
fmv.d.x f13, x8
li x8, 0xcd7c3142fa3ea058
fmv.d.x f14, x8
li x8, 0x4bdb2de8fb527194
fmv.d.x f15, x8
li x8, 0xb77d6d3f6db1d27b
fmv.d.x f16, x8
li x8, 0x89bfb696fff06ede
fmv.d.x f17, x8
li x8, 0xda802fd13f90bc78
fmv.d.x f18, x8
li x8, 0x7b331d3a889a6b32
fmv.d.x f19, x8
li x8, 0xae3fc597ccc40e6b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xff95ae9dca490c2a
sd x10, 0(x9)
li x10, 0x565ca75f771cd1e3
sd x10, 8(x9)
li x10, 0x97d3aba95ae78bd3
sd x10, 16(x9)
li x10, 0xff02c1bcdcf73215
sd x10, 24(x9)
li x10, 0x652fd2008b68f02e
sd x10, 32(x9)
li x10, 0x9367101c74e00eea
sd x10, 40(x9)
li x10, 0xfb3d5d5270142e8c
sd x10, 48(x9)
li x10, 0x6daf400067f9f4c6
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
feq.d x19, f17, f13
csrrs x17, fflags, x0
fence.i
c.and x13, x15
fcvt.l.d x16, f19, rne
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x8)
li x9, 2415919071
lbu x14, 4(x9)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -6246983820812780217 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -1550405427099021949 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f19, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x20, x19, -1607
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
divu x15, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.s x16, f18, f17
csrrs x19, fflags, x0
feq.s x17, f19, f14
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 16(x12)
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
srl x15, x20, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x18
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x19
fence.i
flt.s x20, f14, f19
csrrs x17, fflags, x0
c.addiw x20, 3
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x14, x15
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
fcvt.d.l f20, x14, rup
csrrs x19, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x14
csrrs x17, fflags, x0
fmax.s f20, f16, f20
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.d f19, f17, f15, rtz
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f15, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f20, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
divu x16, x16, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x20
fence.i
fcvt.w.s x15, f16, dyn
csrrs x13, fflags, x0
c.addi x19, -20
c.add x15, x18
li x16, 376180990359987619
csrrw x19, instret, x16
fmadd.d f16, f20, f15, f15, rtz
csrrs x17, fflags, x0
fclass.s x15, f16
csrrs x19, fflags, x0
fcvt.s.w f14, x18, rne
csrrs x16, fflags, x0
lui x19, 811008
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x19, x19
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 14(x8)
divuw x17, x13, x13
li x2, 2415919042
c.sdsp x16, 16(sp)
fmadd.s f18, f15, f17, f17, dyn
csrrs x19, fflags, x0
csrrsi x19, frm, 30
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x17, x13, 17
fli.d f17, 0x1.0p-7
csrrs x19, fflags, x0
li x20, 1
csrrw x17, frm, x20
fmaxm.s f15, f15, f19
csrrs x18, fflags, x0
divuw x17, x16, x18
li x8, 2415919072
lh x13, 2(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f19, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.d x17, f16
csrrs x19, fflags, x0
fmsub.s f16, f19, f19, f17, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f20, f13, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x18, rtz
csrrs x17, fflags, x0
mul x16, x19, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x20, rmm
csrrs x13, fflags, x0
srl x15, x19, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x17, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 57
sraiw x17, x19, 10
fmul.d f16, f18, f13, dyn
csrrs x13, fflags, x0
flt.d x18, f13, f13
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919070
c.sd x14, 0(x9)
feq.s x19, f20, f13
csrrs x15, fflags, x0
fsgnjn.d f13, f20, f20
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x15
fence.i
fleq.s x16, f19, f14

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