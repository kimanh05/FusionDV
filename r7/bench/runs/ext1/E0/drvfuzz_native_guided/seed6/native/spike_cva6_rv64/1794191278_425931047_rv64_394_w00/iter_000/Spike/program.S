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
li x13, 0x92019e549eaea4d4
li x14, 0x76ee54fcdcd8c290
li x15, 0xee3342df1ddb0d4
li x16, 0x3f88018913988258
li x17, 0x380619782ce9052e
li x18, 0x2ea76be02732ba25
li x19, 0xd088b1bb40e55dc6
li x20, 0x7178e89bd55c9145
li x8, 0x5e38023b8a4efa21
fmv.d.x f13, x8
li x8, 0x794171b756440f4
fmv.d.x f14, x8
li x8, 0x840311f45b4aab91
fmv.d.x f15, x8
li x8, 0xa3a340e843b69dea
fmv.d.x f16, x8
li x8, 0xacf8c8e04226ee0b
fmv.d.x f17, x8
li x8, 0xd42383f58b843bdc
fmv.d.x f18, x8
li x8, 0x6ddceb7ea39176a7
fmv.d.x f19, x8
li x8, 0xf791ca9130fcd5a3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x816ded6a7ac03e6a
sd x10, 0(x9)
li x10, 0xec79ac01e57adbff
sd x10, 8(x9)
li x10, 0xbf26184774570218
sd x10, 16(x9)
li x10, 0xb7106de1d9391f36
sd x10, 24(x9)
li x10, 0x29c97dee945d4474
sd x10, 32(x9)
li x10, 0xeaa6d71da6a9d56f
sd x10, 40(x9)
li x10, 0x8c59d724ec9ae707
sd x10, 48(x9)
li x10, 0x88a055a047325d72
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
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f18, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulw x18, x20, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x17, x13, x15
fmaxm.s f18, f15, f17
csrrs x14, fflags, x0
fence.i
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x14, x18, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addiw x19, 24
fence.i
fcvt.wu.d x18, f15, rne
csrrs x14, fflags, x0
srli x14, x17, 52
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fnmadd.s f15, f17, f20, f13, rne
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 4
fence.i
c.mv x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x15, f17, f15
csrrs x14, fflags, x0
fsub.d f19, f16, f14, dyn
csrrs x16, fflags, x0
remuw x13, x13, x16
fleq.d x13, f14, f13
csrrs x16, fflags, x0
sltu x14, x17, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x13, x18, -1076
fmv.x.w x14, f16
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x14, x15, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x15, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
fleq.s x13, f18, f19
csrrs x13, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 3(x10)
csrrs x17, fflags, x0
fli.d f13, 0x1.0p-8
csrrs x18, fflags, x0
fsub.s f16, f17, f18, rmm
csrrs x16, fflags, x0
fcvt.d.wu f18, x14
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x17, 6
li x13, 1 # SDModel boundary_value: integer boundary operand
add x14, x13, x15
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x15, x15
fcvt.s.w f17, x15, rup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 8(sp)
li x9, 2415919072
fsw f15, 7(x9)
csrrs x17, fflags, x0
fcvt.w.d x18, f19, rdn
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
c.add x16, x18
fnmadd.d f15, f15, f18, f15, dyn
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x18, x16, 49
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x17, x13, 22
c.subw x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.s f14, f20, f18
csrrs x18, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x11)
li x12, 2415919049
fsw f13, 14(x12)
csrrs x20, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
divuw x20, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, 17
c.ebreak
slliw x14, x15, 0
fcvtmod.w.d x17, f13, rtz
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
remu x15, x17, x13
xori x20, x17, -1149
remu x16, x13, x17
fsgnjx.d f14, f13, f19
csrrs x14, fflags, x0
fmadd.s f17, f19, f19, f14, dyn
csrrs x18, fflags, x0
c.slli x13, 37
csrrci x13, mtval2, 3
fcvt.l.s x17, f19, rtz
csrrs x16, fflags, x0
fsgnjx.s f16, f15, f16
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x15, x13, 27
li x19, -1 # SDModel boundary_value: integer boundary operand
srai x13, x19, 27
fmul.d f18, f16, f17, dyn
csrrs x18, fflags, x0
fence.i
mulhu x13, x15, x16
mulw x20, x17, x13
fence.i
fence iw, iow
srlw x17, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x18, x18
fmul.d f19, f16, f13, rmm
csrrs x20, fflags, x0
c.add x19, x15
fence.i
li x11, 2415919057
sw x19, 14(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f16, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2315802171 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1319831809 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f18, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
remw x13, x18, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup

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