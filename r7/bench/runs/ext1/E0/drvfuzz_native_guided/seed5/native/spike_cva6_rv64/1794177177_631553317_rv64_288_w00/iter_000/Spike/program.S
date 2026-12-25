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
li x13, 0x7046783317dbc819
li x14, 0x812030e075004ea3
li x15, 0xc920f3e65a911aad
li x16, 0x9855b8037f3f3941
li x17, 0xe921856b744290b4
li x18, 0x58e3036ebe03b467
li x19, 0x238b7fa3053cf384
li x20, 0x8ce8bc171646b644
li x8, 0x7b673e1ebbc40475
fmv.d.x f13, x8
li x8, 0xb01117e39c4f896c
fmv.d.x f14, x8
li x8, 0x768077c1a7cab0f
fmv.d.x f15, x8
li x8, 0x53ed1642500868
fmv.d.x f16, x8
li x8, 0x253e23fd81ab904d
fmv.d.x f17, x8
li x8, 0x5c5ebb132fd0227
fmv.d.x f18, x8
li x8, 0x321e9321fb9f48f9
fmv.d.x f19, x8
li x8, 0x4041315f645e90bc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6afe67df83b45b44
sd x10, 0(x9)
li x10, 0xf535bbda701d75d3
sd x10, 8(x9)
li x10, 0xba8907f041844d6d
sd x10, 16(x9)
li x10, 0xf2829c27ddb8bbee
sd x10, 24(x9)
li x10, 0xadbf93526c0f7a71
sd x10, 32(x9)
li x10, 0x1ef08e055fdfeb9
sd x10, 40(x9)
li x10, 0xbe2552ea8c4d20ed
sd x10, 48(x9)
li x10, 0xba876c67745faecb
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
fmul.s f18, f13, f20, dyn
csrrs x18, fflags, x0
fence ir, io
li x11, 2415919046
c.ld x14, 0(x11)
fmin.d f14, f17, f20
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
add x17, x16, x13
div x18, x14, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, -9
remuw x20, x14, x13
fence.i
c.ebreak
mulhsu x14, x18, x14
c.add x19, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x13, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 86321241 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3079861394 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
addi x14, x18, -398
mulhu x17, x20, x16
xor x19, x20, x18
fcvt.d.s f17, f19
csrrs x15, fflags, x0
csrrwi x15, time, 20
remu x20, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f19, f17, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2114696742254485367 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4049499795025264225 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
srl x15, x18, x19
fdiv.d f20, f15, f15, rmm
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
remu x15, x16, x16
froundnx.s f20, f20, dyn
csrrs x14, fflags, x0
fence.i
li x8, 2415919068
ld x19, 3(x8)
c.srai x14, 43
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 5415906641390105035 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 7315738116178903576 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f15, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f19, f18, f13
csrrs x15, fflags, x0
mul x14, x17, x16
srliw x18, x16, 19
li x11, 2415919049
lhu x20, 14(x11)
fence.tso
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f19, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.s f15, f17, rdn
csrrs x19, fflags, x0
flt.d x20, f18, f20
csrrs x17, fflags, x0
fence.i
fmaxm.s f16, f13, f14
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x17, x20
fmaxm.d f18, f18, f15
csrrs x16, fflags, x0
c.lui x18, 0x15
c.nop
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x15
srai x16, x19, 5
fence iw, ow
csrrci x19, mcause, 6
c.srli x13, 10
csrrwi x13, fflags, 27
csrrwi x14, dpc, 0
fcvt.s.w f13, x20, rtz
csrrs x18, fflags, x0
srlw x16, x16, x15
fence.i
c.li x19, 20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f18, f20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x16, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x16, rmm
csrrs x16, fflags, x0
li x10, 2415919061
c.sd x14, 8(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x18
c.ebreak
li x8, 2415919060
c.ld x15, 16(x8)
li x11, 2415919046
ld x17, 4(x11)
fence.i
fsgnjn.d f17, f18, f18
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.d x18, f16, f18
csrrs x18, fflags, x0
fdiv.d f15, f13, f13, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fmadd.s f13, f18, f18, f15, dyn
csrrs x13, fflags, x0
fcvt.l.d x15, f19, rne
csrrs x19, fflags, x0
fence.i
li x12, 2415919037
fld f17, 5(x12)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.s f18, f15, f15, rup
csrrs x19, fflags, x0
li x2, 2415919062
c.ldsp x20, 8(sp)
xori x20, x20, -1341
csrrci x18, dscratch0, 18
c.add x15, x16
fmaxm.d f18, f19, f14
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x19, x13
fcvt.d.s f18, f17
csrrs x13, fflags, x0
c.srai x13, 16
li x18, 2133992231153425784
csrrc x13, cycle, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addi x13, -6
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup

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