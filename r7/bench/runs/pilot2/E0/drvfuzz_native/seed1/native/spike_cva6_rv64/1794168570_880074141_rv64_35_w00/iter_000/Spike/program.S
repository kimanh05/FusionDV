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
li x13, 0xd72e2393352e48b3
li x14, 0x72635b1e363bbc5e
li x15, 0x5df20d29cc7bf798
li x16, 0x61ad0f5f3b777412
li x17, 0xd8f7df756378d621
li x18, 0x51f1a7926667744b
li x19, 0xb66c217fdd1cd5f4
li x20, 0x4c4450a5b8238914
li x8, 0x2a54ee0923b03980
fmv.d.x f13, x8
li x8, 0xe7e41058b3dccb3f
fmv.d.x f14, x8
li x8, 0x910d208a0bdca125
fmv.d.x f15, x8
li x8, 0x31c5b429cbc298b8
fmv.d.x f16, x8
li x8, 0x30d75669545a3414
fmv.d.x f17, x8
li x8, 0xf28684f0f6f220f
fmv.d.x f18, x8
li x8, 0x5b861e19f634cc6f
fmv.d.x f19, x8
li x8, 0xc8febc6fb378eecd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8e4f99c538832e37
sd x10, 0(x9)
li x10, 0x8ad4e106d790bf46
sd x10, 8(x9)
li x10, 0x6fff81efc4f2018d
sd x10, 16(x9)
li x10, 0x1eac1b2b2e8e369b
sd x10, 24(x9)
li x10, 0x7d3bfab8d417986d
sd x10, 32(x9)
li x10, 0xf9bdcf4cb61483a9
sd x10, 40(x9)
li x10, 0x656e1eb7e91d0cc6
sd x10, 48(x9)
li x10, 0x6464dcbbd1ba2de5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
fsqrt.d f18, f14, rdn
csrrs x18, fflags, x0
mulhsu x19, x17, x18
li x11, 2415919050
c.lw x15, 0(x11)
fence.tso
fence.i
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 6(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f16, f14, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x19, x14, 23
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f16, f17, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.w x14, f13
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f19, f14, f14
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f13, f14, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x20, dscratch1, 31
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.lu.d x20, f17, rne
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f19, 8.0
csrrs x19, fflags, x0
fcvt.d.w f17, x20
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x20
csrrs x18, fflags, x0
fnmadd.d f18, f18, f18, f15, dyn
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sraiw x20, x17, 24
li x14, 0 # SDModel boundary_value: integer boundary operand
mul x19, x14, x14
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x16, -4220488203552410056
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x15, instret, x16
fnmsub.d f14, f14, f17, f15, dyn
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x20, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x18
sraw x19, x17, x16
fltq.d x14, f14, f13
csrrs x20, fflags, x0
fsqrt.d f17, f17, dyn
csrrs x19, fflags, x0
remu x19, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.add x17, x19
fence.i
mul x20, x16, x14
add x15, x17, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 10
fclass.d x18, f18
csrrs x15, fflags, x0
fsgnjx.d f15, f16, f19
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 82155185 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2570632721 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f18, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919054
c.ldsp x13, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x20, x14, x17
fence.i
sra x13, x15, x20
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f19, f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
divw x18, x19, x14
csrrci x18, mtval2, 28
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8559151492516045495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3399807640978689238 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f19, f19, f17
csrrs x17, fflags, x0
ori x13, x14, -417
fminm.s f14, f19, f17
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x14, fflags, x0
c.addiw x17, -2
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x15, x17, x14
li x2, 2415919050
c.ldsp x18, 16(sp)
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x13, x17, x18
li x11, 2415919064
c.ld x13, 16(x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x19, -4
li x9, 2415919048
c.sd x15, 8(x9)
rem x13, x18, x17
fcvt.w.s x17, f17, rup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fmaxm.s f13, f18, f17
csrrs x19, fflags, x0
divw x20, x17, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fleq.s x20, f20, f13
csrrs x19, fflags, x0
li x18, 2979303851905770320
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrs x18, dpc, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, rdn
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x18, x17, 25
rem x20, x14, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x19, x16
fmin.s f15, f15, f13
csrrs x15, fflags, x0
fli.s f19, 0.3125
csrrs x18, fflags, x0
fence.i
fcvt.l.s x17, f18, dyn
csrrs x14, fflags, x0
li x10, 2415919055
lb x18, 7(x10)
fence.i
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x14, rup
csrrs x16, fflags, x0
fcvt.s.wu f17, x14, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sra x16, x16, x20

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