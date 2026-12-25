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
li x13, 0xbd1db13bd00ed43d
li x14, 0x99e1f0cb409e17a3
li x15, 0xed3e07dd8eb13fd3
li x16, 0x97a149bd2837eb68
li x17, 0xb841d68d94c91c8f
li x18, 0x4925ec68b881f55
li x19, 0xb1ede0a59e9db5bf
li x20, 0x621ee3f7133fd49e
li x8, 0xbf09ae90e72af5b
fmv.d.x f13, x8
li x8, 0xda4601d79c74c67b
fmv.d.x f14, x8
li x8, 0xa3d273263142e859
fmv.d.x f15, x8
li x8, 0x7ac30741436da6b8
fmv.d.x f16, x8
li x8, 0x7f36652489d3c7f6
fmv.d.x f17, x8
li x8, 0xbfabd471ceb35a1f
fmv.d.x f18, x8
li x8, 0x1f79d394cd8ecf38
fmv.d.x f19, x8
li x8, 0xcd7fff7982d45576
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x99985d41392d3c24
sd x10, 0(x9)
li x10, 0xb0f0e56d4f8959d2
sd x10, 8(x9)
li x10, 0x49b589a9215d3154
sd x10, 16(x9)
li x10, 0x74cd5e41ee1dc1b4
sd x10, 24(x9)
li x10, 0xc9dc8a9d2b1f2c5
sd x10, 32(x9)
li x10, 0x30e39feff8bd7a87
sd x10, 40(x9)
li x10, 0x1adb6ea790a9416e
sd x10, 48(x9)
li x10, 0xf5cabeba0fc74e22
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
fmin.d f19, f18, f15
csrrs x13, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 3(x9)
fence.i
li x2, 2415919034
c.swsp x16, 0(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fsgnj.d f13, f13, f17
csrrs x19, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x8)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addw x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.s f15, f17, f14, f16, rtz
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fsqrt.s f13, f15, rmm
csrrs x19, fflags, x0
addiw x20, x14, 876
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x19, x14
fence.i
mul x19, x14, x20
mulh x15, x19, x19
c.mv x13, x13
li x19, -2141563056831981501
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrs x13, instret, x19
c.addiw x20, 20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x20, 5
fence.i
fltq.s x16, f18, f20
csrrs x17, fflags, x0
li x10, 2415919034
sh x19, 14(x10)
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x16, x18
c.or x13, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x19, x14, x14
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x19, x15
xori x14, x17, 296
li x11, 2415919063
fsd f17, 9(x11)
csrrs x13, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 11(x9)
fence.i
fnmadd.d f19, f18, f20, f15, rtz
csrrs x20, fflags, x0
fleq.d x15, f20, f17
csrrs x17, fflags, x0
mul x17, x18, x16
li x18, -9154430549626548623
csrrc x18, instret, x18
fltq.d x17, f16, f17
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f17, f16, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
div x13, x19, x16
fleq.d x13, f17, f20
csrrs x16, fflags, x0
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 46
fmul.d f13, f18, f18, rmm
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -8233918721803350677 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -850086725707121513 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f14, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, rtz
csrrs x15, fflags, x0
li x18, -9223372036854775783
csrrw x16, mcause, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919061
sd x17, 0(x12)
fsgnjx.s f13, f16, f18
csrrs x20, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f16, f20, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
divuw x20, x18, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x13, x13, x16
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fence iorw, irw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 14(x12)
csrrsi x17, fflags, 26
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x18, x14
div x16, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919047
c.sw x14, 4(x10)
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 14(x10)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x14, f19, f15
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x15, x15
fleq.s x17, f20, f18
csrrs x14, fflags, x0
srliw x19, x17, 9
fminm.s f16, f13, f16
csrrs x15, fflags, x0
fmadd.d f16, f16, f19, f15, rne
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 15
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 11(x12)
li x17, 4397511684213015261
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x20, instret, x17
fence.i
mulhu x13, x14, x19
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 7(x12)
li x11, 2415919067
flw f19, 10(x11)
csrrs x18, fflags, x0
fmaxm.d f20, f20, f20
csrrs x20, fflags, x0
fsgnj.d f20, f17, f19
csrrs x14, fflags, x0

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