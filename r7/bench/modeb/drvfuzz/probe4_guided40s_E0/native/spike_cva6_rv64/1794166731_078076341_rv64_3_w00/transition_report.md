# SDModel Transition Report

| Item | Value |
| --- | --- |
| Reference implementation | Spike |
| States | 243 |
| Transitions | 242 |
| Unique transitions | 173 |

## Instruction States

| Index | Opcode | Predicates | Instruction |
| --- | --- | --- | --- |
| 0 | `li` | neutral | `li x13, 0x2bed02fdec6d2841` |
| 1 | `li` | neutral | `li x14, 0x3227758485281e4e` |
| 2 | `li` | neutral | `li x15, 0xa7c654728676cfd6` |
| 3 | `li` | neutral | `li x16, 0x92d51a847fb84df7` |
| 4 | `li` | neutral | `li x17, 0xb41c2275e869733e` |
| 5 | `li` | neutral | `li x18, 0x9d6192bc722cfea6` |
| 6 | `li` | neutral | `li x19, 0xcf06c765645aa924` |
| 7 | `li` | neutral | `li x20, 0x3bbf4d023c069f6e` |
| 8 | `li` | neutral | `li x8, 0xd2ce8b411668641` |
| 9 | `fmv.d.x` | neutral | `fmv.d.x f13, x8` |
| 10 | `li` | neutral | `li x8, 0xfbdb2edd0feadc49` |
| 11 | `fmv.d.x` | neutral | `fmv.d.x f14, x8` |
| 12 | `li` | neutral | `li x8, 0xd9947648314ceeb9` |
| 13 | `fmv.d.x` | neutral | `fmv.d.x f15, x8` |
| 14 | `li` | neutral | `li x8, 0x8f10a64db03a4d41` |
| 15 | `fmv.d.x` | neutral | `fmv.d.x f16, x8` |
| 16 | `li` | neutral | `li x8, 0xc75a7ddf25c907ab` |
| 17 | `fmv.d.x` | neutral | `fmv.d.x f17, x8` |
| 18 | `li` | neutral | `li x8, 0x955f9386758430e4` |
| 19 | `fmv.d.x` | neutral | `fmv.d.x f18, x8` |
| 20 | `li` | neutral | `li x8, 0xa5515495568ed7aa` |
| 21 | `fmv.d.x` | neutral | `fmv.d.x f19, x8` |
| 22 | `li` | neutral | `li x8, 0xd997cf517767d71e` |
| 23 | `fmv.d.x` | neutral | `fmv.d.x f20, x8` |
| 24 | `li` | neutral | `li x9, 0x8fffffb8` |
| 25 | `li` | neutral | `li x10, 0x6f0d0efcdba0e1d1` |
| 26 | `sd` | `boundary_value:int-zero` | `sd x10, 0(x9)` |
| 27 | `li` | neutral | `li x10, 0xc07ce203247cba42` |
| 28 | `sd` | `boundary_value:int-bitmask` | `sd x10, 8(x9)` |
| 29 | `li` | neutral | `li x10, 0xf1ef335ef49167cb` |
| 30 | `sd` | `boundary_value:int-bitmask` | `sd x10, 16(x9)` |
| 31 | `li` | neutral | `li x10, 0x734ec5cb068c36fb` |
| 32 | `sd` | neutral | `sd x10, 24(x9)` |
| 33 | `li` | neutral | `li x10, 0xfbb131eb347c49` |
| 34 | `sd` | `boundary_value:int-bitmask` | `sd x10, 32(x9)` |
| 35 | `li` | neutral | `li x10, 0x4ace4ad1de2df465` |
| 36 | `sd` | neutral | `sd x10, 40(x9)` |
| 37 | `li` | neutral | `li x10, 0x93485246684e5194` |
| 38 | `sd` | neutral | `sd x10, 48(x9)` |
| 39 | `li` | neutral | `li x10, 0x74c8e872225433ca` |
| 40 | `sd` | neutral | `sd x10, 56(x9)` |
| 41 | `li` | `boundary_value:int-zero` | `li x8, 0` |
| 42 | `li` | `boundary_value:int-zero` | `li x9, 0` |
| 43 | `li` | `boundary_value:int-zero` | `li x10, 0` |
| 44 | `li` | `boundary_value:int-zero` | `li x11, 0` |
| 45 | `li` | `boundary_value:int-zero` | `li x12, 0` |
| 46 | `li` | neutral | `li x18, -5993465014147685669` |
| 47 | `csrrs` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `csrrs x18, dscratch1, x18` |
| 48 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 49 | `li` | `boundary_value:int-zero` | `li x8, 2415919064` |
| 50 | `lb` | neutral | `lb x16, 6(x8)` |
| 51 | `c.lui` | neutral | `c.lui x20, 0x1e` |
| 52 | `mulhsu` | neutral | `mulhsu x19, x13, x13` |
| 53 | `fcvt.d.w` | neutral | `fcvt.d.w f20, x15` |
| 54 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 55 | `li` | `boundary_value:int-zero` | `li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access` |
| 56 | `c.lw` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `c.lw x13, 16(x11)` |
| 57 | `fdiv.d` | neutral | `fdiv.d f16, f17, f13, rtz` |
| 58 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 59 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 60 | `fmin.s` | neutral | `fmin.s f18, f18, f15` |
| 61 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 62 | `li` | neutral | `li x8, 2415919062` |
| 63 | `c.sw` | `exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `c.sw x15, 12(x8)` |
| 64 | `li` | neutral | `li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup` |
| 65 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup` |
| 66 | `fcvtmod.w.d` | `boundary_value:fp-snan` | `fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup` |
| 67 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 68 | `fsub.s` | `boundary_value:fp-subnormal` | `fsub.s f18, f17, f18, rne` |
| 69 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 70 | `c.or` | `boundary_value:int-zero` | `c.or x15, x15` |
| 71 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-zero` | `li x17, 0 # SDModel boundary_value: integer boundary operand` |
| 72 | `mulw` | `boundary_value:int-zero` | `mulw x19, x17, x18` |
| 73 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 74 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 75 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `li x19, -9223372036854775808` |
| 76 | `li` | `boundary_value:int-minus-one` | `li x13, -1 # SDModel boundary_value: signed division overflow corner` |
| 77 | `remw` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `remw x19, x19, x13` |
| 78 | `feq.d` | neutral | `feq.d x19, f19, f16` |
| 79 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 80 | `fcvt.w.d` | `boundary_value:int-zero` | `fcvt.w.d x17, f13, rmm` |
| 81 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 82 | `sll` | `boundary_value:int-zero` | `sll x20, x19, x15` |
| 83 | `fclass.s` | neutral | `fclass.s x16, f17` |
| 84 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 85 | `fmax.d` | neutral | `fmax.d f15, f15, f14` |
| 86 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 87 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand` |
| 88 | `sub` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `sub x19, x17, x18` |
| 89 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup` |
| 90 | `li` | `boundary_value:int-bitmask` | `li x8, 2147483648 # Pseudo instruction for data-sensitive setup` |
| 91 | `fmv.w.x` | `boundary_value:int-bitmask` | `fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup` |
| 92 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `li x8, 0 # Pseudo instruction for data-sensitive setup` |
| 93 | `fmv.w.x` | `boundary_value:int-zero` | `fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup` |
| 94 | `fle.s` | `boundary_value:fp-zero` | `fle.s x20, f14, f16 # Post data-sensitive cleanup` |
| 95 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 96 | `li` | neutral | `li x14, -2147483648 # SDModel boundary_value: integer boundary operand` |
| 97 | `c.or` | `boundary_value:int-zero` | `c.or x15, x14` |
| 98 | `feq.d` | neutral | `feq.d x18, f17, f20` |
| 99 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 100 | `li` | `boundary_value:int-zero` | `li x8, 2415919060` |
| 101 | `fsw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `fsw f13, 1(x8)` |
| 102 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 103 | `div` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `div x13, x16, x19` |
| 104 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 105 | `fmsub.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmsub.s f14, f17, f13, f18, rne` |
| 106 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 107 | `li` | neutral | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 108 | `fmv.w.x` | neutral | `fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup` |
| 109 | `fmv.x.w` | `boundary_value:fp-qnan` | `fmv.x.w x15, f15 # Post data-sensitive cleanup` |
| 110 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 111 | `li` | neutral | `li x8, 2139095041 # Pseudo instruction for data-sensitive setup` |
| 112 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup` |
| 113 | `fcvt.w.s` | `boundary_value:fp-snan` | `fcvt.w.s x16, f16, dyn # Post data-sensitive cleanup` |
| 114 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 115 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup` |
| 116 | `li` | neutral | `li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup` |
| 117 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup` |
| 118 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 1 # Pseudo instruction for data-sensitive setup` |
| 119 | `fmv.d.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup` |
| 120 | `fsgnjn.d` | `boundary_value:fp-subnormal` | `fsgnjn.d f19, f14, f16 # Post data-sensitive cleanup` |
| 121 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 122 | `divu` | neutral | `divu x16, x16, x19` |
| 123 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup` |
| 124 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 2147483648 # Pseudo instruction for data-sensitive setup` |
| 125 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal`<br>`boundary_value:int-bitmask` | `fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup` |
| 126 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `li x8, 0 # Pseudo instruction for data-sensitive setup` |
| 127 | `fmv.w.x` | `boundary_value:int-zero` | `fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup` |
| 128 | `fsgnjx.s` | `boundary_value:fp-zero` | `fsgnjx.s f14, f14, f20 # Post data-sensitive cleanup` |
| 129 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 130 | `fsqrt.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fsqrt.d f19, f15, rup` |
| 131 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 132 | `li` | neutral | `li x17, -2147483648 # SDModel boundary_value: integer boundary operand` |
| 133 | `slliw` | `boundary_value:int-zero` | `slliw x13, x17, 9` |
| 134 | `fmadd.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fmadd.d f16, f18, f15, f17, dyn` |
| 135 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 136 | `c.subw` | `boundary_value:int-zero` | `c.subw x15, x13` |
| 137 | `li` | `boundary_value:int-zero` | `li x20, 0 # SDModel boundary_value: integer boundary operand` |
| 138 | `fcvt.d.wu` | `boundary_value:fp-qnan`<br>`boundary_value:int-zero` | `fcvt.d.wu f15, x20` |
| 139 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 140 | `li` | `boundary_value:int-zero` | `li x8, 2415919040` |
| 141 | `c.lw` | `boundary_value:int-bitmask` | `c.lw x15, 16(x8)` |
| 142 | `fadd.s` | `boundary_value:fp-zero` | `fadd.s f15, f16, f14, rtz` |
| 143 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 144 | `li` | `boundary_value:int-zero` | `li x9, 2415919050` |
| 145 | `sh` | `boundary_value:int-zero` | `sh x19, 0(x9)` |
| 146 | `li` | neutral | `li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access` |
| 147 | `c.lwsp` | `boundary_value:int-zero` | `c.lwsp x19, 0(sp)` |
| 148 | `fleq.s` | `boundary_value:fp-zero` | `fleq.s x19, f14, f20` |
| 149 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 150 | `divu` | neutral | `divu x19, x14, x17` |
| 151 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 152 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x19, 2147483647 # SDModel boundary_value: integer boundary operand` |
| 153 | `c.addi` | neutral | `c.addi x19, -14` |
| 154 | `li` | neutral | `li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup` |
| 155 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup` |
| 156 | `fcvt.d.s` | `boundary_value:fp-zero` | `fcvt.d.s f16, f15 # Post data-sensitive cleanup` |
| 157 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 158 | `c.addi16sp` | `boundary_value:int-bitmask` | `c.addi16sp sp, 16` |
| 159 | `li` | `boundary_value:int-bitmask` | `li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand` |
| 160 | `c.sub` | `boundary_value:int-bitmask` | `c.sub x14, x14` |
| 161 | `li` | neutral | `li x8, 2415919049` |
| 162 | `sd` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `sd x20, 10(x8)` |
| 163 | `fnmsub.d` | `boundary_value:fp-qnan` | `fnmsub.d f17, f19, f18, f18, rne` |
| 164 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 165 | `fleq.d` | `boundary_value:fp-qnan` | `fleq.d x16, f18, f20` |
| 166 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 167 | `li` | neutral | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 168 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup` |
| 169 | `fround.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fround.s f17, f15, dyn # Post data-sensitive cleanup` |
| 170 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 171 | `li` | `boundary_value:int-zero` | `li x18, 0 # SDModel boundary_value: integer boundary operand` |
| 172 | `c.add` | `boundary_value:int-zero` | `c.add x17, x18` |
| 173 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 174 | `fmul.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmul.s f18, f17, f19, rtz` |
| 175 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 176 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand` |
| 177 | `slliw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `slliw x19, x14, 18` |
| 178 | `fmadd.s` | `boundary_value:fp-zero` | `fmadd.s f19, f19, f13, f20, rne` |
| 179 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 180 | `c.ebreak` | `exception_trigger:cause:0x3`<br>`exception_trigger:system-or-privileged`<br>`exception_trigger:trap` | `c.ebreak` |
| 181 | `fround.s` | `boundary_value:fp-zero` | `fround.s f20, f20, dyn` |
| 182 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 183 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 184 | `remuw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `remuw x13, x18, x14` |
| 185 | `fsgnjn.s` | `boundary_value:fp-qnan` | `fsgnjn.s f19, f19, f17` |
| 186 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 187 | `csrrwi` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `csrrwi x17, dscratch1, 14` |
| 188 | `slti` | neutral | `slti x17, x20, 1828` |
| 189 | `sraiw` | `boundary_value:int-bitmask` | `sraiw x15, x13, 16` |
| 190 | `li` | `boundary_value:int-zero` | `li x10, 2415919057` |
| 191 | `lb` | neutral | `lb x20, 11(x10)` |
| 192 | `rem` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `rem x19, x16, x17` |
| 193 | `li` | `boundary_value:int-bitmask` | `li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand` |
| 194 | `mul` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `mul x17, x18, x20` |
| 195 | `fminm.d` | `boundary_value:fp-qnan` | `fminm.d f18, f19, f13` |
| 196 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 197 | `div` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `div x20, x19, x14` |
| 198 | `li` | neutral | `li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access` |
| 199 | `c.lwsp` | neutral | `c.lwsp x16, 12(sp)` |
| 200 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup` |
| 201 | `li` | `boundary_value:int-bitmask` | `li x8, 2147483648 # Pseudo instruction for data-sensitive setup` |
| 202 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup` |
| 203 | `fsqrt.s` | `boundary_value:fp-zero` | `fsqrt.s f18, f19, rtz # Post data-sensitive cleanup` |
| 204 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 205 | `li` | `boundary_value:int-bitmask` | `li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup` |
| 206 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup` |
| 207 | `fcvt.w.d` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `fcvt.w.d x14, f20, dyn # Post data-sensitive cleanup` |
| 208 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 209 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand` |
| 210 | `mulhsu` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `mulhsu x15, x14, x19` |
| 211 | `li` | neutral | `li x16, 2147483647 # SDModel boundary_value: integer boundary operand` |
| 212 | `srliw` | neutral | `srliw x13, x16, 25` |
| 213 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-max` | `li x14, -1 # SDModel boundary_value: integer boundary operand` |
| 214 | `sltiu` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `sltiu x19, x14, -1190` |
| 215 | `mulhsu` | `boundary_value:int-zero` | `mulhsu x16, x13, x20` |
| 216 | `c.slli` | `boundary_value:int-zero` | `c.slli x16, 56` |
| 217 | `li` | `boundary_value:int-minus-one` | `li x14, 2147483647 # SDModel boundary_value: integer boundary operand` |
| 218 | `xori` | neutral | `xori x14, x14, -1541` |
| 219 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `li x18, -1 # SDModel boundary_value: integer boundary operand` |
| 220 | `sltiu` | `boundary_value:int-minus-one` | `sltiu x18, x18, 87` |
| 221 | `fence` | `exception_trigger:ordering-cache-or-privileged` | `fence io, i` |
| 222 | `fsub.d` | `boundary_value:fp-qnan` | `fsub.d f19, f14, f19, dyn` |
| 223 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 224 | `mul` | `boundary_value:int-zero` | `mul x18, x16, x15` |
| 225 | `sllw` | `boundary_value:int-zero` | `sllw x20, x17, x19` |
| 226 | `fsgnj.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fsgnj.s f19, f17, f17` |
| 227 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 228 | `fmv.d.x` | `boundary_value:int-zero` | `fmv.d.x f13, x19` |
| 229 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 230 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand` |
| 231 | `c.add` | `boundary_value:int-bitmask` | `c.add x17, x19` |
| 232 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 233 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 234 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 235 | `fminm.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fminm.s f18, f19, f14` |
| 236 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 237 | `fmv.x.w` | `boundary_value:fp-qnan` | `fmv.x.w x16, f18` |
| 238 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 239 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 240 | `c.mv` | neutral | `c.mv x16, x19` |
| 241 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand` |
| 242 | `c.srai` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `c.srai x15, 31` |

## Transitions

| Index | From | To | From Predicates | To Predicates |
| --- | --- | --- | --- | --- |
| 0 | `li` | `li` | neutral | neutral |
| 1 | `li` | `li` | neutral | neutral |
| 2 | `li` | `li` | neutral | neutral |
| 3 | `li` | `li` | neutral | neutral |
| 4 | `li` | `li` | neutral | neutral |
| 5 | `li` | `li` | neutral | neutral |
| 6 | `li` | `li` | neutral | neutral |
| 7 | `li` | `li` | neutral | neutral |
| 8 | `li` | `fmv.d.x` | neutral | neutral |
| 9 | `fmv.d.x` | `li` | neutral | neutral |
| 10 | `li` | `fmv.d.x` | neutral | neutral |
| 11 | `fmv.d.x` | `li` | neutral | neutral |
| 12 | `li` | `fmv.d.x` | neutral | neutral |
| 13 | `fmv.d.x` | `li` | neutral | neutral |
| 14 | `li` | `fmv.d.x` | neutral | neutral |
| 15 | `fmv.d.x` | `li` | neutral | neutral |
| 16 | `li` | `fmv.d.x` | neutral | neutral |
| 17 | `fmv.d.x` | `li` | neutral | neutral |
| 18 | `li` | `fmv.d.x` | neutral | neutral |
| 19 | `fmv.d.x` | `li` | neutral | neutral |
| 20 | `li` | `fmv.d.x` | neutral | neutral |
| 21 | `fmv.d.x` | `li` | neutral | neutral |
| 22 | `li` | `fmv.d.x` | neutral | neutral |
| 23 | `fmv.d.x` | `li` | neutral | neutral |
| 24 | `li` | `li` | neutral | neutral |
| 25 | `li` | `sd` | neutral | `boundary_value:int-zero` |
| 26 | `sd` | `li` | `boundary_value:int-zero` | neutral |
| 27 | `li` | `sd` | neutral | `boundary_value:int-bitmask` |
| 28 | `sd` | `li` | `boundary_value:int-bitmask` | neutral |
| 29 | `li` | `sd` | neutral | `boundary_value:int-bitmask` |
| 30 | `sd` | `li` | `boundary_value:int-bitmask` | neutral |
| 31 | `li` | `sd` | neutral | neutral |
| 32 | `sd` | `li` | neutral | neutral |
| 33 | `li` | `sd` | neutral | `boundary_value:int-bitmask` |
| 34 | `sd` | `li` | `boundary_value:int-bitmask` | neutral |
| 35 | `li` | `sd` | neutral | neutral |
| 36 | `sd` | `li` | neutral | neutral |
| 37 | `li` | `sd` | neutral | neutral |
| 38 | `sd` | `li` | neutral | neutral |
| 39 | `li` | `sd` | neutral | neutral |
| 40 | `sd` | `li` | neutral | `boundary_value:int-zero` |
| 41 | `li` | `li` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 42 | `li` | `li` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 43 | `li` | `li` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 44 | `li` | `li` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 45 | `li` | `li` | `boundary_value:int-zero` | neutral |
| 46 | `li` | `csrrs` | neutral | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` |
| 47 | `csrrs` | `fence.i` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `exception_trigger:ordering-cache-or-privileged` |
| 48 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-zero` |
| 49 | `li` | `lb` | `boundary_value:int-zero` | neutral |
| 50 | `lb` | `c.lui` | neutral | neutral |
| 51 | `c.lui` | `mulhsu` | neutral | neutral |
| 52 | `mulhsu` | `fcvt.d.w` | neutral | neutral |
| 53 | `fcvt.d.w` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 54 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 55 | `li` | `c.lw` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 56 | `c.lw` | `fdiv.d` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | neutral |
| 57 | `fdiv.d` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 58 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 59 | `fence.i` | `fmin.s` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 60 | `fmin.s` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 61 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 62 | `li` | `c.sw` | neutral | `exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 63 | `c.sw` | `li` | `exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | neutral |
| 64 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 65 | `fmv.d.x` | `fcvtmod.w.d` | `boundary_value:fp-qnan` | `boundary_value:fp-snan` |
| 66 | `fcvtmod.w.d` | `csrrs` | `boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 67 | `csrrs` | `fsub.s` | `exception_trigger:csr-access` | `boundary_value:fp-subnormal` |
| 68 | `fsub.s` | `csrrs` | `boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 69 | `csrrs` | `c.or` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 70 | `c.or` | `li` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-zero` |
| 71 | `li` | `mulw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-zero` | `boundary_value:int-zero` |
| 72 | `mulw` | `fence.i` | `boundary_value:int-zero` | `exception_trigger:ordering-cache-or-privileged` |
| 73 | `fence.i` | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `exception_trigger:ordering-cache-or-privileged` |
| 74 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` |
| 75 | `li` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `boundary_value:int-minus-one` |
| 76 | `li` | `remw` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` |
| 77 | `remw` | `feq.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | neutral |
| 78 | `feq.d` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 79 | `csrrs` | `fcvt.w.d` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 80 | `fcvt.w.d` | `csrrs` | `boundary_value:int-zero` | `exception_trigger:csr-access` |
| 81 | `csrrs` | `sll` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 82 | `sll` | `fclass.s` | `boundary_value:int-zero` | neutral |
| 83 | `fclass.s` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 84 | `csrrs` | `fmax.d` | `exception_trigger:csr-access` | neutral |
| 85 | `fmax.d` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 86 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` |
| 87 | `li` | `sub` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 88 | `sub` | `csrrw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `exception_trigger:csr-access` |
| 89 | `csrrw` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask` |
| 90 | `li` | `fmv.w.x` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask` |
| 91 | `fmv.w.x` | `li` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 92 | `li` | `fmv.w.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `boundary_value:int-zero` |
| 93 | `fmv.w.x` | `fle.s` | `boundary_value:int-zero` | `boundary_value:fp-zero` |
| 94 | `fle.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 95 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 96 | `li` | `c.or` | neutral | `boundary_value:int-zero` |
| 97 | `c.or` | `feq.d` | `boundary_value:int-zero` | neutral |
| 98 | `feq.d` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 99 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 100 | `li` | `fsw` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 101 | `fsw` | `csrrs` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `exception_trigger:csr-access` |
| 102 | `csrrs` | `div` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` |
| 103 | `div` | `fence.i` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `exception_trigger:ordering-cache-or-privileged` |
| 104 | `fence.i` | `fmsub.s` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 105 | `fmsub.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 106 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 107 | `li` | `fmv.w.x` | neutral | neutral |
| 108 | `fmv.w.x` | `fmv.x.w` | neutral | `boundary_value:fp-qnan` |
| 109 | `fmv.x.w` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 110 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 111 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 112 | `fmv.w.x` | `fcvt.w.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `boundary_value:fp-snan` |
| 113 | `fcvt.w.s` | `csrrs` | `boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 114 | `csrrs` | `csrrw` | `exception_trigger:csr-access` | `exception_trigger:csr-access` |
| 115 | `csrrw` | `li` | `exception_trigger:csr-access` | neutral |
| 116 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 117 | `fmv.d.x` | `li` | `boundary_value:fp-qnan` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 118 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 119 | `fmv.d.x` | `fsgnjn.d` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-subnormal` |
| 120 | `fsgnjn.d` | `csrrs` | `boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 121 | `csrrs` | `divu` | `exception_trigger:csr-access` | neutral |
| 122 | `divu` | `csrrw` | neutral | `exception_trigger:csr-access` |
| 123 | `csrrw` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 124 | `li` | `fmv.w.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal`<br>`boundary_value:int-bitmask` |
| 125 | `fmv.w.x` | `li` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal`<br>`boundary_value:int-bitmask` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 126 | `li` | `fmv.w.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `boundary_value:int-zero` |
| 127 | `fmv.w.x` | `fsgnjx.s` | `boundary_value:int-zero` | `boundary_value:fp-zero` |
| 128 | `fsgnjx.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 129 | `csrrs` | `fsqrt.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 130 | `fsqrt.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 131 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 132 | `li` | `slliw` | neutral | `boundary_value:int-zero` |
| 133 | `slliw` | `fmadd.d` | `boundary_value:int-zero` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 134 | `fmadd.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 135 | `csrrs` | `c.subw` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 136 | `c.subw` | `li` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 137 | `li` | `fcvt.d.wu` | `boundary_value:int-zero` | `boundary_value:fp-qnan`<br>`boundary_value:int-zero` |
| 138 | `fcvt.d.wu` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:int-zero` | `exception_trigger:csr-access` |
| 139 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 140 | `li` | `c.lw` | `boundary_value:int-zero` | `boundary_value:int-bitmask` |
| 141 | `c.lw` | `fadd.s` | `boundary_value:int-bitmask` | `boundary_value:fp-zero` |
| 142 | `fadd.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 143 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 144 | `li` | `sh` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 145 | `sh` | `li` | `boundary_value:int-zero` | neutral |
| 146 | `li` | `c.lwsp` | neutral | `boundary_value:int-zero` |
| 147 | `c.lwsp` | `fleq.s` | `boundary_value:int-zero` | `boundary_value:fp-zero` |
| 148 | `fleq.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 149 | `csrrs` | `divu` | `exception_trigger:csr-access` | neutral |
| 150 | `divu` | `fence.i` | neutral | `exception_trigger:ordering-cache-or-privileged` |
| 151 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 152 | `li` | `c.addi` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | neutral |
| 153 | `c.addi` | `li` | neutral | neutral |
| 154 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 155 | `fmv.d.x` | `fcvt.d.s` | `boundary_value:fp-qnan` | `boundary_value:fp-zero` |
| 156 | `fcvt.d.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 157 | `csrrs` | `c.addi16sp` | `exception_trigger:csr-access` | `boundary_value:int-bitmask` |
| 158 | `c.addi16sp` | `li` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask` |
| 159 | `li` | `c.sub` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask` |
| 160 | `c.sub` | `li` | `boundary_value:int-bitmask` | neutral |
| 161 | `li` | `sd` | neutral | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 162 | `sd` | `fnmsub.d` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `boundary_value:fp-qnan` |
| 163 | `fnmsub.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 164 | `csrrs` | `fleq.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 165 | `fleq.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 166 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 167 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 168 | `fmv.w.x` | `fround.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 169 | `fround.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 170 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 171 | `li` | `c.add` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 172 | `c.add` | `fence.i` | `boundary_value:int-zero` | `exception_trigger:ordering-cache-or-privileged` |
| 173 | `fence.i` | `fmul.s` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 174 | `fmul.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 175 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 176 | `li` | `slliw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 177 | `slliw` | `fmadd.s` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `boundary_value:fp-zero` |
| 178 | `fmadd.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 179 | `csrrs` | `c.ebreak` | `exception_trigger:csr-access` | `exception_trigger:cause:0x3`<br>`exception_trigger:system-or-privileged`<br>`exception_trigger:trap` |
| 180 | `c.ebreak` | `fround.s` | `exception_trigger:cause:0x3`<br>`exception_trigger:system-or-privileged`<br>`exception_trigger:trap` | `boundary_value:fp-zero` |
| 181 | `fround.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 182 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 183 | `fence.i` | `remuw` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` |
| 184 | `remuw` | `fsgnjn.s` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `boundary_value:fp-qnan` |
| 185 | `fsgnjn.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 186 | `csrrs` | `csrrwi` | `exception_trigger:csr-access` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` |
| 187 | `csrrwi` | `slti` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | neutral |
| 188 | `slti` | `sraiw` | neutral | `boundary_value:int-bitmask` |
| 189 | `sraiw` | `li` | `boundary_value:int-bitmask` | `boundary_value:int-zero` |
| 190 | `li` | `lb` | `boundary_value:int-zero` | neutral |
| 191 | `lb` | `rem` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 192 | `rem` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-bitmask` |
| 193 | `li` | `mul` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 194 | `mul` | `fminm.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan` |
| 195 | `fminm.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 196 | `csrrs` | `div` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` |
| 197 | `div` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | neutral |
| 198 | `li` | `c.lwsp` | neutral | neutral |
| 199 | `c.lwsp` | `csrrw` | neutral | `exception_trigger:csr-access` |
| 200 | `csrrw` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask` |
| 201 | `li` | `fmv.w.x` | `boundary_value:int-bitmask` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` |
| 202 | `fmv.w.x` | `fsqrt.s` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `boundary_value:fp-zero` |
| 203 | `fsqrt.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 204 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask` |
| 205 | `li` | `fmv.d.x` | `boundary_value:int-bitmask` | `boundary_value:fp-qnan` |
| 206 | `fmv.d.x` | `fcvt.w.d` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 207 | `fcvt.w.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `exception_trigger:csr-access` |
| 208 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 209 | `li` | `mulhsu` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` |
| 210 | `mulhsu` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | neutral |
| 211 | `li` | `srliw` | neutral | neutral |
| 212 | `srliw` | `li` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-max` |
| 213 | `li` | `sltiu` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-max` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` |
| 214 | `sltiu` | `mulhsu` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `boundary_value:int-zero` |
| 215 | `mulhsu` | `c.slli` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 216 | `c.slli` | `li` | `boundary_value:int-zero` | `boundary_value:int-minus-one` |
| 217 | `li` | `xori` | `boundary_value:int-minus-one` | neutral |
| 218 | `xori` | `li` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` |
| 219 | `li` | `sltiu` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `boundary_value:int-minus-one` |
| 220 | `sltiu` | `fence` | `boundary_value:int-minus-one` | `exception_trigger:ordering-cache-or-privileged` |
| 221 | `fence` | `fsub.d` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-qnan` |
| 222 | `fsub.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 223 | `csrrs` | `mul` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 224 | `mul` | `sllw` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 225 | `sllw` | `fsgnj.s` | `boundary_value:int-zero` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 226 | `fsgnj.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 227 | `csrrs` | `fmv.d.x` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 228 | `fmv.d.x` | `csrrs` | `boundary_value:int-zero` | `exception_trigger:csr-access` |
| 229 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 230 | `li` | `c.add` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask` |
| 231 | `c.add` | `fence.i` | `boundary_value:int-bitmask` | `exception_trigger:ordering-cache-or-privileged` |
| 232 | `fence.i` | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `exception_trigger:ordering-cache-or-privileged` |
| 233 | `fence.i` | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `exception_trigger:ordering-cache-or-privileged` |
| 234 | `fence.i` | `fminm.s` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 235 | `fminm.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 236 | `csrrs` | `fmv.x.w` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 237 | `fmv.x.w` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 238 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 239 | `fence.i` | `c.mv` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 240 | `c.mv` | `li` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` |
| 241 | `li` | `c.srai` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
