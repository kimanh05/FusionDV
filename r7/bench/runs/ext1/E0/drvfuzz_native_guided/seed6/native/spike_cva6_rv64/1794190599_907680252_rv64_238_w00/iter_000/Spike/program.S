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
li x13, 0x5379e4dc7e1c3c70
li x14, 0xdefe6f34c4ed6a44
li x15, 0x8b1d095a3d526f9b
li x16, 0xae65d0c1e05bcd14
li x17, 0xe7b2faa8cfca5509
li x18, 0xd54391f59ed3bb4e
li x19, 0x309f9f46d71976e4
li x20, 0x504e882fbd7b54e5
li x8, 0xf216ee15894da09f
fmv.d.x f13, x8
li x8, 0x8813e12b8ed3d7ea
fmv.d.x f14, x8
li x8, 0xa71d0bf1905d5a77
fmv.d.x f15, x8
li x8, 0xb51b4c6e12c0abbe
fmv.d.x f16, x8
li x8, 0xf6329e174427038a
fmv.d.x f17, x8
li x8, 0xc1cb621897f36e42
fmv.d.x f18, x8
li x8, 0x71dcfb7342af9ebb
fmv.d.x f19, x8
li x8, 0x67cade99e47cabe3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x142ad9c0a680cb4a
sd x10, 0(x9)
li x10, 0xad39c8889163b14d
sd x10, 8(x9)
li x10, 0xd0acea7f4ef3b7b0
sd x10, 16(x9)
li x10, 0xb49347ef82c70ebf
sd x10, 24(x9)
li x10, 0x16439ace2fc1fbc6
sd x10, 32(x9)
li x10, 0x876b000ee162fa98
sd x10, 40(x9)
li x10, 0x85e1f56adace31f2
sd x10, 48(x9)
li x10, 0x57e06155ec36fa7e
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
li x10, 2415919059
c.lw x14, 8(x10)
fmaxm.d f18, f17, f15
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919048
c.sw x14, 0(x11)
li x12, 2415919071
flw f20, 11(x12)
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f16, f19, f14
csrrs x19, fflags, x0
fle.d x14, f18, f20
csrrs x19, fflags, x0
srai x18, x13, 20
fence orw, ior
fle.d x18, f19, f19
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.d x17, f17, f18
csrrs x13, fflags, x0
fence.tso
li x20, 8591301797754458840
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch1, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x20, x17
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -3570096959956114175 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 743211482703159268 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f19, 1.5
csrrs x15, fflags, x0
mulw x16, x17, x18
fnmsub.d f20, f18, f20, f20, rtz
csrrs x13, fflags, x0
fmadd.s f19, f15, f16, f20, rne
csrrs x19, fflags, x0
andi x13, x16, 135
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3454771163 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2511347272 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.d f17, f15, f19, f13, rne
csrrs x19, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
flt.d x16, f13, f17
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
csrrci x17, frm, 11
fence.i
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x17
fsgnjx.s f17, f18, f15
csrrs x14, fflags, x0
fcvt.d.s f14, f14
csrrs x18, fflags, x0
mulh x19, x19, x19
li x12, 2415919067
c.lw x13, 16(x12)
fcvt.d.l f17, x16, dyn
csrrs x13, fflags, x0
c.srli x15, 14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f18, f17, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.subw x14, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
csrrwi x13, dpc, 19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x17, x18, 2
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f19, f18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
and x16, x20, x15
li x2, 2415919040
c.swsp x17, 16(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, rup
csrrs x19, fflags, x0
fmin.d f19, f19, f19
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x14, 6
fminm.s f15, f19, f13
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x15, 33
addi x16, x16, -922
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
mulh x20, x14, x15
divu x13, x16, x20
divu x14, x14, x16
srli x17, x16, 35
li x2, 2415919036
c.ldsp x17, 16(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xor x17, x14, x19
slti x20, x20, -203
c.srai x13, 38
fle.d x18, f19, f19
csrrs x14, fflags, x0
c.srai x15, 54
fadd.s f13, f20, f20, rmm
csrrs x20, fflags, x0
li x16, 12
csrrw x16, fflags, x16
fence.i
fnmsub.s f19, f17, f13, f17, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 7(x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x15, x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.slli x16, 59
fclass.s x14, f14
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x17
fnmsub.d f20, f18, f15, f13, dyn
csrrs x14, fflags, x0
fcvt.w.s x16, f20, dyn
csrrs x20, fflags, x0
fltq.s x14, f17, f20
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addw x13, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulw x19, x18, x16
fmv.x.d x18, f13
csrrs x20, fflags, x0
fence.i
and x14, x18, x18
c.ebreak
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x14, x16
xor x19, x16, x14
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access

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