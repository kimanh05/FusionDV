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
li x13, 0x7f3088f9e1219d9c
li x14, 0xec551a22eeba9f7
li x15, 0xfbe6a06d02bbb3af
li x16, 0x8f9cfe0e1519dde
li x17, 0xcc082a914b663775
li x18, 0xca070f3f4f02367a
li x19, 0xc110bdf144d4e9b2
li x20, 0x96871e40a7aa4c85
li x8, 0xbf1cea44886587e5
fmv.d.x f13, x8
li x8, 0x8f643ccd66007097
fmv.d.x f14, x8
li x8, 0x68523ecc6a9b8f51
fmv.d.x f15, x8
li x8, 0x87470505332c029e
fmv.d.x f16, x8
li x8, 0xf928903f1e884934
fmv.d.x f17, x8
li x8, 0xc3e28ef28caf2a9d
fmv.d.x f18, x8
li x8, 0xda20306f50d5fbcf
fmv.d.x f19, x8
li x8, 0xf4156e8b42410b65
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x787f5009af9f8acb
sd x10, 0(x9)
li x10, 0x350cb61685758533
sd x10, 8(x9)
li x10, 0xf3810c771d6ede23
sd x10, 16(x9)
li x10, 0x9fb685fbc0ed3096
sd x10, 24(x9)
li x10, 0x5beefc79d3cfdcb
sd x10, 32(x9)
li x10, 0xe87f465dc6fd3820
sd x10, 40(x9)
li x10, 0xc5b82ec21c5bce73
sd x10, 48(x9)
li x10, 0xb7d878531a190e51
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
fcvt.lu.s x18, f18, rmm
csrrs x20, fflags, x0
fmaxm.d f15, f16, f18
csrrs x18, fflags, x0
fmul.s f13, f17, f14, rup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 15(x12)
csrrs x14, fflags, x0
addw x15, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrci x15, mtval, 27
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x17, x19, -349
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x16, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x13
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x17, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 0(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x13, fflags, x0
li x11, 2415919070
fsw f18, 0(x11)
csrrs x13, fflags, x0
mulw x20, x18, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
remu x17, x19, x15
fdiv.d f18, f15, f20, rdn
csrrs x16, fflags, x0
fmv.d.x f17, x18
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, dyn
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x16, rup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x13, 23
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.d x15, f17, dyn
csrrs x14, fflags, x0
fcvt.d.w f16, x14
csrrs x15, fflags, x0
c.lui x20, 0xc
sraiw x16, x15, 29
li x11, 2415919055
c.sw x13, 4(x11)
fence.i
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x14, x20, x17
fcvt.s.lu f19, x19, rtz
csrrs x14, fflags, x0
fence io, io
srlw x17, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.d x17, f13, f19
csrrs x15, fflags, x0
divw x15, x14, x18
c.srai x14, 28
fleq.d x14, f13, f18
csrrs x19, fflags, x0
c.lui x13, 0x1e
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 8
fmadd.s f16, f13, f19, f18, rdn
csrrs x15, fflags, x0
sll x20, x20, x20
fminm.s f15, f16, f13
csrrs x13, fflags, x0
fence.i
c.sub x13, x13
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x19, x17
mulhu x20, x14, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x15, x17, -1109
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1218059665 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2146425410 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltu x13, x13, x17
c.ebreak
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x15, 1074496788
csrrc x19, dcsr, x15
fence.i
fminm.s f13, f16, f15
csrrs x18, fflags, x0
fltq.s x15, f15, f17
csrrs x17, fflags, x0
c.andi x14, 23
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -31
fence.i
c.xor x14, x15
rem x20, x15, x13
fminm.s f16, f17, f18
csrrs x16, fflags, x0
flt.d x18, f20, f14
csrrs x13, fflags, x0
c.li x19, -24
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, 20
fence.i
li x9, 2415919052
flw f14, 3(x9)
csrrs x14, fflags, x0
and x13, x14, x13
fence.tso
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x19, x20
fdiv.d f19, f19, f13, rup
csrrs x20, fflags, x0
li x9, 2415919058
fsw f18, 13(x9)
csrrs x14, fflags, x0
fmv.d.x f16, x17
csrrs x20, fflags, x0
lui x17, 888832
div x17, x19, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x13
fmaxm.s f13, f17, f16
csrrs x17, fflags, x0
remu x14, x15, x17
li x2, 2415919065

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