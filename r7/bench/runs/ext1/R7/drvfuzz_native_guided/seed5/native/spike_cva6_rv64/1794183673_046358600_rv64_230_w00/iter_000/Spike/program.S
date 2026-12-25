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
li x13, 0x966fd29d7ff385ab
li x14, 0xca8509b684b37ae0
li x15, 0x6c08974dd424bb68
li x16, 0x842985d3cf056a7d
li x17, 0x4532ace3d84a10f9
li x18, 0x72208cec2f22a861
li x19, 0xbede36a42d879351
li x20, 0xf297bc53c70dc9
li x8, 0xeb2db8b4ad8e9aa5
fmv.d.x f13, x8
li x8, 0x313edd585e057c43
fmv.d.x f14, x8
li x8, 0xad9199bdaaac80aa
fmv.d.x f15, x8
li x8, 0x17ced1abdcb20549
fmv.d.x f16, x8
li x8, 0xaf3911d4e7b8a77f
fmv.d.x f17, x8
li x8, 0xf15df0deec144c74
fmv.d.x f18, x8
li x8, 0xda99596c7c3652a7
fmv.d.x f19, x8
li x8, 0x78ce06b61dfdd24a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7afa3d510490bb09
sd x10, 0(x9)
li x10, 0xd66ae1f781e007f1
sd x10, 8(x9)
li x10, 0x92637b0ecb148ada
sd x10, 16(x9)
li x10, 0xd50f273cf32f3f79
sd x10, 24(x9)
li x10, 0xf6694ff5334d2b07
sd x10, 32(x9)
li x10, 0xfc7a3fa17c03880c
sd x10, 40(x9)
li x10, 0x51e1123ba7fe4b82
sd x10, 48(x9)
li x10, 0x3b44433cda0bf0e4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x15, x18
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x20, rtz
csrrs x20, fflags, x0
remw x18, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 11(x8)
csrrs x17, fflags, x0
c.srai x14, 52
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 3(x12)
li x8, 2415919069
sw x19, 4(x8)
mulhsu x15, x17, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -2375741316908514920 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -1534087051837490323 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f14, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x17, dpc, 17
mul x16, x17, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 0(x8)
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, dyn
csrrs x13, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 6(x11)
fsgnjn.s f17, f15, f14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.s f15, f20, f20, f17, rne
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slt x16, x16, x19
fence.i
flt.s x19, f15, f14
csrrs x17, fflags, x0
fence.i
add x16, x18, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
sraiw x17, x20, 26
remw x19, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fcvt.w.s x17, f20, dyn
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
srl x19, x20, x18
fmin.s f18, f14, f14
csrrs x19, fflags, x0
subw x14, x17, x20
fdiv.s f13, f16, f17, dyn
csrrs x14, fflags, x0
remw x19, x20, x18
fcvt.s.w f14, x13, rdn
csrrs x19, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 11(x11)
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x8)
fence.i
li x10, 2415919063
fsd f20, 2(x10)
csrrs x16, fflags, x0
fcvt.w.s x13, f13, dyn
csrrs x20, fflags, x0
fsgnjn.s f15, f16, f17
csrrs x13, fflags, x0
fmadd.s f18, f19, f13, f20, rdn
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 19
xori x18, x13, -1689
divuw x13, x19, x19
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 6(x11)
csrrs x19, fflags, x0
fence.i
c.srai x15, 4
fsgnjx.d f17, f19, f14
csrrs x14, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x8)
fle.d x13, f14, f20
csrrs x18, fflags, x0
c.sub x14, x15
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x20, x13
fence.i
fence.i
fsub.d f19, f16, f16, rtz
csrrs x13, fflags, x0
li x20, 4
csrrs x18, fflags, x20
remu x13, x17, x15
fence.i
fcvtmod.w.d x20, f18, rtz
csrrs x16, fflags, x0
li x2, 2415919039
c.sdsp x14, 16(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ori x19, x17, 873
li x19, 3277098846371742204
csrrc x14, dpc, x19
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
sll x20, x15, x16
fmsub.d f20, f13, f13, f15, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f14, f19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x15, 15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x15, x19, 13
fcvt.wu.d x16, f17, rne
csrrs x18, fflags, x0
remu x16, x20, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
subw x15, x18, x17
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x11)
c.addw x14, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
sll x20, x20, x17
fsgnjn.s f19, f18, f20
csrrs x13, fflags, x0
csrrci x16, mcause, 22
divu x17, x16, x13
csrrsi x20, mtval2, 19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fclass.d x20, f20
csrrs x16, fflags, x0
c.lui x17, 0x7
srlw x19, x15, x17
fmaxm.d f15, f20, f16
csrrs x19, fflags, x0
fadd.s f19, f17, f14, rup
csrrs x20, fflags, x0
mulw x18, x16, x16
li x12, 2415919070
fld f17, 4(x12)
csrrs x19, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
li x19, -1 # SDModel boundary_value: integer boundary operand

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