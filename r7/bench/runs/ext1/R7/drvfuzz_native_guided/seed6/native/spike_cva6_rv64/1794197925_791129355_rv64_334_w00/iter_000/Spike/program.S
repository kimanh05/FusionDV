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
li x13, 0x683f558e97ba8c4e
li x14, 0xdd8fe8c060d21971
li x15, 0xea9e994b20d54940
li x16, 0xe518a0aaad28b485
li x17, 0x93a03109134480b5
li x18, 0x76ce49099ac008e3
li x19, 0x3fd152ff7174b6da
li x20, 0x9adb7172005a1f91
li x8, 0x5da915eec7438d4b
fmv.d.x f13, x8
li x8, 0xd7c3c00eb7be375c
fmv.d.x f14, x8
li x8, 0x79485d8593fc3410
fmv.d.x f15, x8
li x8, 0x814a408ba6eec074
fmv.d.x f16, x8
li x8, 0x37d80c814a4d1884
fmv.d.x f17, x8
li x8, 0x70431670a7737973
fmv.d.x f18, x8
li x8, 0x851af776a3958395
fmv.d.x f19, x8
li x8, 0x4bda3fd811bbb9f4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x43f83433e03af853
sd x10, 0(x9)
li x10, 0x6459221d4c9e6aec
sd x10, 8(x9)
li x10, 0x317d159cfc3edad1
sd x10, 16(x9)
li x10, 0xaba2fd896b7560eb
sd x10, 24(x9)
li x10, 0x2c81b133d71353c
sd x10, 32(x9)
li x10, 0x6b38678d98ccce7
sd x10, 40(x9)
li x10, 0xe6a97b8509a4fb9e
sd x10, 48(x9)
li x10, 0xe9b01c09fa2651fb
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
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x15, x16, -459
addw x15, x20, x14
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x19, x15
li x17, 3692035223956461719
csrrs x13, instret, x17
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x13, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f15, f13, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f18, f16, f15
csrrs x19, fflags, x0
c.or x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
sraiw x14, x19, 15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x16
andi x14, x20, 1816
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 44
flt.d x18, f16, f18
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x13, x17
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 10(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srl x16, x20, x16
fsub.s f14, f13, f13, dyn
csrrs x20, fflags, x0
c.mv x17, x16
or x20, x16, x19
fleq.s x18, f20, f17
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.w.x f18, x13
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sll x16, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
mulw x18, x14, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x19, x16, 1551
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 2(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f16, f20, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrsi x15, dscratch1, 3
mul x15, x15, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f17, f20, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f20, f15, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x19, x18, x19
fence.i
fcvt.s.l f17, x14, rne
csrrs x15, fflags, x0
fmv.x.d x19, f20
csrrs x14, fflags, x0
fcvt.d.s f20, f17
csrrs x13, fflags, x0
remu x16, x17, x14
csrrci x16, dpc, 29
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x19, x18
feq.s x15, f14, f19
csrrs x20, fflags, x0
fli.s f15, 4.0
csrrs x17, fflags, x0
fleq.s x17, f17, f18
csrrs x18, fflags, x0
fround.d f14, f19, rmm
csrrs x17, fflags, x0
mulhu x14, x15, x15
c.mv x19, x13
fmaxm.s f13, f16, f18
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x14
csrrs x15, fflags, x0
li x2, 2415919059
c.lwsp x18, 12(sp)
sltu x14, x14, x13
feq.s x15, f14, f14
csrrs x16, fflags, x0
li x11, 2415919034
fld f20, 1(x11)
csrrs x15, fflags, x0
fence.i
fcvt.d.lu f18, x16, dyn
csrrs x13, fflags, x0
c.addi16sp sp, 16
c.lui x19, 0xffffb
fle.d x17, f17, f13
csrrs x15, fflags, x0
flt.s x14, f18, f20
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f16, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fadd.s f16, f16, f18, rne
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fli.d f20, -1.0
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x20, x19, x20
mulh x15, x18, x20
fence.i
c.ebreak
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x18
sub x17, x16, x20
fli.d f16, 1.0
csrrs x15, fflags, x0
fence.i
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x20, x15, 58
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 6023139308108517660 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032
fld f20, 3(x12)
csrrs x14, fflags, x0
fence.i
feq.s x19, f13, f13
csrrs x20, fflags, x0
li x9, 2415919036
lhu x17, 16(x9)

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