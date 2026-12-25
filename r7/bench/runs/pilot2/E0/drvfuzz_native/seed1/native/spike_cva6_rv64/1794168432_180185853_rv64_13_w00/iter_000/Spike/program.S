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
li x13, 0xeeea19ac449647dc
li x14, 0xbf966bbbf11bf26d
li x15, 0xc3d57e2d5acc0b78
li x16, 0x4ca65ae23a46d57a
li x17, 0x335363a2d1dc772
li x18, 0xe62bebca14a201de
li x19, 0x795bb01cd30b7f76
li x20, 0x88d09709cc4704da
li x8, 0xc3c4d4159f7abe2b
fmv.d.x f13, x8
li x8, 0x741c2175ab00e59f
fmv.d.x f14, x8
li x8, 0x270c6192ac0302eb
fmv.d.x f15, x8
li x8, 0xf7659fc82d79ebf3
fmv.d.x f16, x8
li x8, 0x7445c5cd82b60492
fmv.d.x f17, x8
li x8, 0x6431eb944bce8934
fmv.d.x f18, x8
li x8, 0xdf17cd7e5f5edaf8
fmv.d.x f19, x8
li x8, 0x2133257c8cfc9216
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa968d3da0cefc2c9
sd x10, 0(x9)
li x10, 0xd4a78110aae05868
sd x10, 8(x9)
li x10, 0x2c398046d3ff611c
sd x10, 16(x9)
li x10, 0x5cf5e9df8c58e550
sd x10, 24(x9)
li x10, 0xb9629090f6929faa
sd x10, 32(x9)
li x10, 0x6d40af6c23fd6cc8
sd x10, 40(x9)
li x10, 0x8d3fc4e5e9c10bce
sd x10, 48(x9)
li x10, 0x2363da418b7e820a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 11(x9)
fence.i
fence.i
divu x18, x14, x15
fmv.d.x f13, x16
csrrs x19, fflags, x0
andi x13, x15, 1712
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x18, x14
fcvt.w.s x13, f20, rne
csrrs x19, fflags, x0
fsqrt.d f17, f14, rmm
csrrs x15, fflags, x0
c.subw x14, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
andi x14, x17, 733
fnmadd.s f20, f16, f17, f19, rtz
csrrs x14, fflags, x0
fence.i
mulhsu x17, x15, x18
add x19, x15, x15
c.li x19, 4
divw x16, x17, x18
fcvt.d.wu f15, x16
csrrs x15, fflags, x0
fnmsub.s f13, f13, f17, f13, rmm
csrrs x16, fflags, x0
fmul.s f15, f13, f19, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f20, f16, f18
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 0(sp)
sllw x13, x20, x15
froundnx.s f17, f19, rne
csrrs x15, fflags, x0
sllw x15, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f15, f13, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x20, x19
mulw x19, x19, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x18
csrrs x16, fflags, x0
fminm.s f13, f17, f20
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x17, rmm
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x14, x18, -1385
fmv.x.d x20, f17
csrrs x15, fflags, x0
fltq.d x17, f13, f17
csrrs x20, fflags, x0
li x11, 2415919053
c.sw x15, 8(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919057
lw x18, 6(x11)
lui x17, 839680
fence.i
srl x15, x16, x17
sll x20, x15, x17
fence.i
fle.s x18, f15, f20
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x11, 2415919050
fsw f16, 0(x11)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.s f16, f17, f14, f16, dyn
csrrs x14, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 13(x10)
fcvt.d.lu f16, x14, rmm
csrrs x20, fflags, x0
fmv.x.d x14, f15
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x15
li x19, 6793567193132251263
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrc x18, instret, x19
c.ebreak
flt.s x19, f15, f19
csrrs x19, fflags, x0
li x8, 2415919068
lhu x13, 9(x8)
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slti x13, x20, -1442
c.srli x14, 19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
c.or x14, x15
csrrsi x14, fcsr, 15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhu x16, x19, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -19
fence.i
c.lui x13, 0x1b
fcvt.d.lu f16, x18, rne
csrrs x13, fflags, x0
fcvt.d.s f13, f15
csrrs x14, fflags, x0
divu x17, x17, x15
li x12, 2415919051
sb x19, 13(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sll x14, x19, x17
srlw x14, x17, x14
div x20, x18, x16
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 7(x12)
csrrs x19, fflags, x0
c.srai x14, 44
c.sub x13, x15
fclass.d x18, f18
csrrs x20, fflags, x0
fcvt.w.d x15, f16, rdn
csrrs x19, fflags, x0
fround.d f13, f20, rtz
csrrs x13, fflags, x0
li x15, 1124272912
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrw x15, dcsr, x15
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x15, x18
csrrsi x14, fcsr, 17
div x17, x13, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x15, fflags, x0
fround.s f16, f20, rmm
csrrs x15, fflags, x0
fminm.s f19, f13, f18
csrrs x14, fflags, x0
fence.i
li x12, 2415919066
ld x18, 0(x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fminm.s f16, f20, f16
csrrs x19, fflags, x0
fclass.d x19, f20
csrrs x15, fflags, x0
li x12, 2415919065
c.sd x13, 8(x12)
fence.i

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