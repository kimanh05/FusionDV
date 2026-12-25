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
li x13, 0x112eafc664b4d9d3
li x14, 0xf638a16c16dc8b7e
li x15, 0x7483a700f861604d
li x16, 0x27420fbf8a74f075
li x17, 0x789871df8c2e607d
li x18, 0xa16fdae2707e3ed9
li x19, 0x6e168ae43bb408a
li x20, 0x159a49cefaf34ced
li x8, 0x7f8104b50abc86cd
fmv.d.x f13, x8
li x8, 0xd751963577a98f41
fmv.d.x f14, x8
li x8, 0xfbfe2b092dfb8410
fmv.d.x f15, x8
li x8, 0xf1b66795f74092ad
fmv.d.x f16, x8
li x8, 0x949a3548d0e20da0
fmv.d.x f17, x8
li x8, 0xa487220ea938665
fmv.d.x f18, x8
li x8, 0xbedca73abc40756c
fmv.d.x f19, x8
li x8, 0xe8f0a2a6b31fa6b4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbfbf7eb825e0588e
sd x10, 0(x9)
li x10, 0xfb66f46efa0b65cf
sd x10, 8(x9)
li x10, 0x433bd6f62958d932
sd x10, 16(x9)
li x10, 0x570c7f0bfb4e7580
sd x10, 24(x9)
li x10, 0xf5deff0191a4b26
sd x10, 32(x9)
li x10, 0x6a794f83abc12692
sd x10, 40(x9)
li x10, 0xfa70ffffb4f98a23
sd x10, 48(x9)
li x10, 0xb325c51993937252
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
csrrwi x14, time, 26
mulhu x20, x16, x17
c.add x17, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x13, x15, x16
fdiv.s f16, f16, f16, rtz
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, -467
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x19, 0xfffe7
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x18, 7
li x10, 2415919066
c.ld x15, 0(x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x17, x20
c.slli x13, 39
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.d f19, f17, f17
csrrs x16, fflags, x0
c.nop
c.xor x13, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x14, dyn
csrrs x18, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmaxm.s f18, f17, f19
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x13, x20, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x14, -23
fence.i
fmaxm.d f14, f14, f20
csrrs x16, fflags, x0
fclass.s x18, f15
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.d x15, f16, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x19
fround.d f14, f14, rdn
csrrs x15, fflags, x0
fround.d f13, f13, dyn
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x13, x16
fence.i
fence.i
c.li x14, 12
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x14, x15, 41
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x13, x13, -599
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, dyn
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x19, x13, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
fltq.d x19, f14, f16
csrrs x15, fflags, x0
fmv.w.x f16, x17
csrrs x17, fflags, x0
srlw x13, x15, x19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
fmul.d f17, f20, f15, rne
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1643003826 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3252354506 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.d f17, f13, f13
csrrs x19, fflags, x0
fmadd.d f20, f14, f14, f15, rup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli x14, x14, 53
li x19, -1 # SDModel boundary_value: integer boundary operand
xori x18, x19, -823
li x19, 1 # SDModel boundary_value: integer boundary operand
slt x16, x19, x16
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 12(x8)
fmul.s f13, f18, f16, dyn
csrrs x17, fflags, x0
div x19, x18, x18
fleq.s x18, f14, f19
csrrs x16, fflags, x0
fcvt.l.d x15, f15, rdn
csrrs x15, fflags, x0
ori x18, x17, -695
fmv.x.w x19, f13
csrrs x20, fflags, x0
fence.i
flt.s x19, f20, f13
csrrs x13, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 13(x10)
csrrs x18, fflags, x0
li x14, 0
csrrs x14, frm, x14
fclass.d x19, f19
csrrs x13, fflags, x0
c.srli x15, 46
xori x18, x16, 1982
fence.i
fence.i
fmv.w.x f16, x20
csrrs x16, fflags, x0
remuw x13, x19, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
slliw x15, x17, 10
froundnx.s f14, f20, dyn
csrrs x14, fflags, x0
c.slli x15, 32
c.slli x18, 36
fli.s f18, 4.0
csrrs x13, fflags, x0
fence.i
li x17, 1124833552
csrrs x18, dcsr, x17
fcvt.wu.s x20, f16, dyn
csrrs x15, fflags, x0
lui x20, 512000
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x16, dyn
csrrs x14, fflags, x0
divuw x19, x16, x16
lui x15, 978944
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x12, 2415919055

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