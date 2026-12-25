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
li x13, 0x27debfba1700c741
li x14, 0x3766cfccfddf6942
li x15, 0x3dbc382accb60f58
li x16, 0x366d80d87bb09a6
li x17, 0x6b4e87802693d40c
li x18, 0xf09a0b2183a5f545
li x19, 0xa4e5241c3a864627
li x20, 0x492ad5654676fd46
li x8, 0x17a1530f0759fb70
fmv.d.x f13, x8
li x8, 0xb59d707b656f9133
fmv.d.x f14, x8
li x8, 0x48bd00031cf09330
fmv.d.x f15, x8
li x8, 0x7d820aaf1ec80ef8
fmv.d.x f16, x8
li x8, 0x360285cecd7fe6df
fmv.d.x f17, x8
li x8, 0x90c383431fdc566c
fmv.d.x f18, x8
li x8, 0x70e30bbbde9c368b
fmv.d.x f19, x8
li x8, 0x9c5364c111ec48a9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3c75bc0c46d7b110
sd x10, 0(x9)
li x10, 0xa0be2853ecc2d15e
sd x10, 8(x9)
li x10, 0xe5fecb8e15cce95e
sd x10, 16(x9)
li x10, 0xf8371dc5ca5454db
sd x10, 24(x9)
li x10, 0xf2007b05f13883db
sd x10, 32(x9)
li x10, 0xc682b6df74dd1a3f
sd x10, 40(x9)
li x10, 0xc52c660eb39a2a33
sd x10, 48(x9)
li x10, 0xdc22fcbd080df13a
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
srliw x18, x18, 23
xori x20, x16, 1374
fence.i
li x15, 95
csrrw x14, fcsr, x15
li x11, 2415919040
sd x20, 10(x11)
mulhsu x15, x13, x16
sllw x14, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f14, 8.0
csrrs x19, fflags, x0
li x10, 2415919035
c.ld x14, 8(x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x17, 16
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x20, 0xf
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
div x15, x20, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
srl x15, x20, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rup
csrrs x16, fflags, x0
sub x19, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x18, x16, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f19, f18, f18, dyn
csrrs x13, fflags, x0
lui x20, 864256
li x8, 2415919064
lhu x14, 3(x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x15
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x14, x19
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x12)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 16(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.d f18, f14, f19, rup
csrrs x15, fflags, x0
fmaxm.d f13, f15, f15
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
mulh x19, x14, x15
li x11, 2415919060
lb x19, 6(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6956124230639109880
csrrw x19, dpc, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x18
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f13, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919034
c.lwsp x20, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x16, dyn
csrrs x20, fflags, x0
fence.i
fdiv.d f13, f19, f15, rtz
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x18, x16, x17
li x8, 2415919035
sb x19, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.s f18, f13, f13
csrrs x17, fflags, x0
fli.s f16, inf
csrrs x17, fflags, x0
mulh x13, x17, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8520196914050760515 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -5092687200479597058 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x11, 2415919053
c.sw x13, 4(x11)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 8(x9)
csrrs x14, fflags, x0
fcvt.w.d x17, f17, dyn
csrrs x19, fflags, x0
c.li x16, 30
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 434274424 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4285897705 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x17, f16, f16
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2305017287058610318 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1102908457739723633 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
srlw x16, x14, x20
fcvt.d.w f18, x14
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sraw x17, x16, x19
fmaxm.d f20, f18, f17
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x13, x18
c.addw x15, x13
sll x13, x16, x17
fsub.s f20, f13, f16, rne
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x16, x18, -311
fence.i
c.lui x20, 0x18
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 5(x10)
csrrs x19, fflags, x0
fence.i
fence.i
c.or x13, x15
c.subw x13, x15
fli.d f15, min
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f18, f13, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.andi x13, 7
li x10, 2415919067
sd x14, 3(x10)
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x17
fsub.s f15, f18, f15, rtz
csrrs x15, fflags, x0
fsgnj.d f15, f18, f14
csrrs x14, fflags, x0
c.lui x20, 0xfffff
fsgnj.s f13, f19, f20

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