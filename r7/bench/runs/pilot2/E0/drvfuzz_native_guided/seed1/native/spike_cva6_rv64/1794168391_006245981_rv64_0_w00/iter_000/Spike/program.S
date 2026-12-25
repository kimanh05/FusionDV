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
li x13, 0x61150d2cc22bd720
li x14, 0x33750000d0b211b
li x15, 0xa425b289eb19c56a
li x16, 0x92e62f6c0fbad86b
li x17, 0xac8cacca02653a64
li x18, 0xffa28daf856a29be
li x19, 0xf32f08dd2b1a502b
li x20, 0x81a62f7c470827a8
li x8, 0x79b664da691fd8e6
fmv.d.x f13, x8
li x8, 0x7a081d1216f0facb
fmv.d.x f14, x8
li x8, 0xb3d2ea032cc65913
fmv.d.x f15, x8
li x8, 0xbc6bb1069a158aba
fmv.d.x f16, x8
li x8, 0xac84dc21f96e40f9
fmv.d.x f17, x8
li x8, 0x863f9925024307c5
fmv.d.x f18, x8
li x8, 0x988625fb8269fcb4
fmv.d.x f19, x8
li x8, 0xd32150de156db670
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x75f143f76582cab
sd x10, 0(x9)
li x10, 0xb5299fa9eb6c0daa
sd x10, 8(x9)
li x10, 0x62ef07562d1b3eb
sd x10, 16(x9)
li x10, 0x7da91221c925f797
sd x10, 24(x9)
li x10, 0x36a2d6d439277e36
sd x10, 32(x9)
li x10, 0x5e191c5fb5284d92
sd x10, 40(x9)
li x10, 0x81b24a95977c1e56
sd x10, 48(x9)
li x10, 0x5c023184f24ad251
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x19, x15, x18
c.mv x17, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 16(sp)
fcvtmod.w.d x16, f19, rtz
csrrs x18, fflags, x0
divw x15, x20, x15
feq.s x18, f16, f13
csrrs x14, fflags, x0
fnmsub.s f16, f13, f16, f20, rmm
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x17
fence w, rw
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f17, f18, f19, rmm
csrrs x17, fflags, x0
fsgnj.s f19, f16, f19
csrrs x19, fflags, x0
li x8, 2415919033
sw x13, 1(x8)
feq.d x15, f15, f14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 7049683497584031299
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x13, dscratch1, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x14, x15, x14
mulhu x19, x18, x17
c.andi x14, -32
srl x20, x17, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 23
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x17, fflags, x0
fdiv.d f14, f16, f13, rtz
csrrs x19, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 8(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.d f18, f19, f16
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 0(sp)
c.nop
divuw x18, x18, x16
li x13, 3
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrc x15, frm, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f19, f14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x14, x20, 28
fmv.w.x f13, x15
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.d f19, f20, f15
csrrs x16, fflags, x0
fence.i
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f13, f13, f16
csrrs x16, fflags, x0
c.nop
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x15
c.srli x14, 54
c.addiw x16, -8
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -376095842739707402 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -8091993428797681715 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f14, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.d f19, f18, f13, rdn
csrrs x18, fflags, x0
csrrsi x19, cycle, 21
fcvt.lu.d x13, f19, rmm
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x19, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
mulw x20, x19, x18
fround.s f16, f16, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x15, x17, x19
fmadd.s f14, f18, f18, f20, rmm
csrrs x17, fflags, x0
fdiv.s f19, f13, f18, rmm
csrrs x20, fflags, x0
sra x19, x18, x19
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 9(x11)
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x18, x16
c.lui x16, 0x13
mulhsu x15, x20, x13
fence.i
c.add x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919054
c.ld x14, 8(x8)
fcvt.d.w f14, x18
csrrs x16, fflags, x0
c.nop
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 63
fround.d f14, f15, rdn
csrrs x15, fflags, x0
sub x18, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x14
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 14(x8)
li x16, -632100128900805692
csrrw x15, dscratch0, x16
fli.s f18, 32768.0
csrrs x19, fflags, x0
srl x15, x16, x16
fence.i
sub x15, x19, x20
froundnx.d f16, f20, rup
csrrs x18, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2675794285 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0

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