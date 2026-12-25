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
li x13, 0x3e1fe6337ad6519c
li x14, 0x44fcfa0b6f79c742
li x15, 0xebf81e892928ea8c
li x16, 0xed37db7832ac4067
li x17, 0xf8580988cb05f141
li x18, 0xd0789fc992617064
li x19, 0xd3679f0c972062af
li x20, 0x7c07d61769ca58bc
li x8, 0x4b2bbf395ef20593
fmv.d.x f13, x8
li x8, 0x63f6f194d94ec8dc
fmv.d.x f14, x8
li x8, 0x882ebfc43664ccb3
fmv.d.x f15, x8
li x8, 0x72af26286da648fe
fmv.d.x f16, x8
li x8, 0xfc55ceb62fbbccb7
fmv.d.x f17, x8
li x8, 0xa966513cec44b3a2
fmv.d.x f18, x8
li x8, 0x1fa56bc923da84e1
fmv.d.x f19, x8
li x8, 0xc3ea4881b351753f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd53deb172fb41915
sd x10, 0(x9)
li x10, 0x16475177810a0b38
sd x10, 8(x9)
li x10, 0x158d75db61ab9cfe
sd x10, 16(x9)
li x10, 0x287eaecd89ec86cc
sd x10, 24(x9)
li x10, 0xe7af29d2a0033e6f
sd x10, 32(x9)
li x10, 0xc6039905826072e8
sd x10, 40(x9)
li x10, 0x8f2338beb9983d9
sd x10, 48(x9)
li x10, 0x3bd4d3041b15d657
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x20
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x15
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x12)
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x19, x20
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x20, x16
li x11, 2415919057
c.sd x14, 16(x11)
fround.d f19, f16, dyn
csrrs x13, fflags, x0
csrrsi x17, mcause, 18
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 2(x8)
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 0(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
remw x20, x15, x16
fsgnjx.d f13, f16, f17
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, -19
froundnx.s f16, f17, rtz
csrrs x17, fflags, x0
feq.s x19, f19, f20
csrrs x20, fflags, x0
lui x18, 966656
slti x17, x18, -396
fsub.d f17, f20, f14, rtz
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x15
andi x13, x18, 1220
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.d f15, f14, f19, rup
csrrs x20, fflags, x0
fence.i
addiw x19, x15, -505
csrrci x18, fcsr, 8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x13
c.mv x17, x20
fence.i
mulhu x14, x13, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
sltu x16, x13, x14
c.subw x15, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
fle.s x18, f14, f14
csrrs x17, fflags, x0
divu x18, x15, x17
csrrwi x15, frm, 24
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence rw, rw
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f19, f16, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x14, x13, 1767
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 12(x12)
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f18, f19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
divw x17, x17, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x20, dpc, 27
fmv.d.x f16, x19
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f13, f14, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x9, 2415919053
c.sd x15, 0(x9)
fclass.d x19, f20
csrrs x18, fflags, x0
fminm.d f17, f13, f15
csrrs x17, fflags, x0
fltq.d x18, f14, f19
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f15, 2.5
csrrs x20, fflags, x0
remu x15, x14, x17
fsqrt.s f15, f13, rtz
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, rne
csrrs x17, fflags, x0
fmsub.s f20, f14, f14, f16, rne
csrrs x17, fflags, x0
fsub.s f15, f19, f20, rtz
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f20, f18, f14, rup
csrrs x14, fflags, x0
fence.i
fli.s f13, 0x1.0p-7
csrrs x15, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x11)
divuw x18, x18, x14
remu x16, x13, x17
fence.i
fle.s x17, f18, f18
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, -14
li x9, 2415919064
c.sd x14, 8(x9)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x16, x13, x15
fence.tso
fence.i
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 12(sp)
fdiv.s f20, f20, f17, dyn
csrrs x17, fflags, x0
fsgnjn.d f14, f19, f16
csrrs x18, fflags, x0
c.mv x19, x14
mulhu x13, x18, x17
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x13, x17
li x10, 2415919055
lwu x16, 10(x10)
fmadd.d f16, f17, f16, f16, dyn
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
srli x17, x20, 63
addiw x19, x18, -886
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x18, x16, 16
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f19, f16, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919047
fld f14, 11(x9)
csrrs x15, fflags, x0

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