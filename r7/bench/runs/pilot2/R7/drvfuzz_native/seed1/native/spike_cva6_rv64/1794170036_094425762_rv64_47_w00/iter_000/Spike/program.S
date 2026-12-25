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
li x13, 0xce92f6ee197ae466
li x14, 0xcccb934590adadb0
li x15, 0xdfff6fdfcce81add
li x16, 0x1f506b28b840e165
li x17, 0x722750f36d7a20c0
li x18, 0x5febb49430808198
li x19, 0x499ea18610ef4acc
li x20, 0x3b60d06f2555ca11
li x8, 0x5eb88cb3f86c161
fmv.d.x f13, x8
li x8, 0x488c907c577b2088
fmv.d.x f14, x8
li x8, 0xb9b6751dc97e2fbf
fmv.d.x f15, x8
li x8, 0x1f651a1b39597e3e
fmv.d.x f16, x8
li x8, 0x7987b13d1adf0eba
fmv.d.x f17, x8
li x8, 0x613e85797c0e62bb
fmv.d.x f18, x8
li x8, 0x4fe89c70c6babde5
fmv.d.x f19, x8
li x8, 0xe66c0fceea05a0a6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9579e8c0db53df08
sd x10, 0(x9)
li x10, 0x9c4e17bbcdcdacfd
sd x10, 8(x9)
li x10, 0x2fbe32be5b39ec48
sd x10, 16(x9)
li x10, 0xbe7df648128c6f07
sd x10, 24(x9)
li x10, 0xd4be6ff17e0e1b93
sd x10, 32(x9)
li x10, 0x2f78c944c510c79a
sd x10, 40(x9)
li x10, 0x4ca0067e3f693682
sd x10, 48(x9)
li x10, 0x88e6db6713f8e6e8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrci x13, frm, 23
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x17, x16
mulh x14, x20, x17
add x16, x20, x20
fsqrt.d f18, f19, rne
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
sllw x13, x13, x13
fmax.s f18, f18, f16
csrrs x13, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addi x13, 24
li x2, 2415919041
c.sdsp x15, 16(sp)
fence.i
c.ebreak
mulh x19, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x13, rup
csrrs x15, fflags, x0
fmax.d f17, f17, f17
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 9
li x8, 2415919069
lwu x15, 2(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 0(x9)
csrrs x20, fflags, x0
fleq.d x17, f19, f15
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f19, f17, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f16, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
remuw x16, x18, x15
csrrci x17, mcause, 28
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x19, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
slti x14, x17, -133
fence.i
fminm.d f20, f18, f15
csrrs x19, fflags, x0
divu x17, x13, x13
fleq.d x15, f19, f20
csrrs x20, fflags, x0
srli x14, x19, 51
mulw x13, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f19, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x15, dyn
csrrs x16, fflags, x0
csrrci x18, time, 5
addw x14, x16, x20
fcvt.l.d x15, f14, rne
csrrs x20, fflags, x0
fence.i
fnmsub.d f19, f17, f14, f18, rne
csrrs x17, fflags, x0
fence.i
fltq.s x19, f17, f14
csrrs x16, fflags, x0
fli.d f14, nan
csrrs x16, fflags, x0
feq.d x20, f19, f19
csrrs x14, fflags, x0
li x2, 2415919072
c.ldsp x17, 0(sp)
fence.i
sltu x15, x14, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, rne
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
andi x19, x20, -1635
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.wu.s x14, f14, dyn
csrrs x15, fflags, x0
sraw x16, x20, x18
fminm.s f20, f14, f13
csrrs x16, fflags, x0
csrrwi x18, mscratch, 25
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 1(x9)
csrrs x16, fflags, x0
fli.s f20, min
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
fmul.s f14, f16, f18, dyn
csrrs x15, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 9(x10)
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 3(x8)
slli x18, x15, 11
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
c.addw x14, x13
fcvt.w.d x15, f20, rmm
csrrs x17, fflags, x0
fence.i
remw x16, x17, x18
c.addiw x15, -29
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, rmm
csrrs x16, fflags, x0
fminm.s f14, f13, f20
csrrs x13, fflags, x0
c.li x14, 12
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f17, f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.s x20, f15, dyn
csrrs x17, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, 29
li x19, 1 # SDModel boundary_value: integer boundary operand
c.slli x19, 44
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.d.x f18, x13
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f16, f19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi16sp sp, 16
c.slli x13, 48
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x15, x20
fsub.s f19, f16, f16, rup
csrrs x13, fflags, x0
divw x17, x19, x18
csrrwi x14, instret, 0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x14, 28
div x19, x19, x19
li x8, 2415919047
c.sd x15, 8(x8)
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 2(x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x15
c.or x14, x13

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