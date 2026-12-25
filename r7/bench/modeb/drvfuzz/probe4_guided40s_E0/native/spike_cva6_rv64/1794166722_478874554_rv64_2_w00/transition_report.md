# SDModel Transition Report

| Item | Value |
| --- | --- |
| Reference implementation | Spike |
| States | 254 |
| Transitions | 253 |
| Unique transitions | 170 |

## Instruction States

| Index | Opcode | Predicates | Instruction |
| --- | --- | --- | --- |
| 0 | `li` | neutral | `li x13, 0x8a3b77e743dd7e6a` |
| 1 | `li` | neutral | `li x14, 0xd3479672e4dffd42` |
| 2 | `li` | neutral | `li x15, 0xb699d1dbdf8d7830` |
| 3 | `li` | neutral | `li x16, 0x55428fb7e4d92deb` |
| 4 | `li` | neutral | `li x17, 0x366cd2da6e3ef1ba` |
| 5 | `li` | neutral | `li x18, 0x55274348962c2320` |
| 6 | `li` | neutral | `li x19, 0x5f25f7a1a03d939e` |
| 7 | `li` | neutral | `li x20, 0x1e424f80571259dc` |
| 8 | `li` | neutral | `li x8, 0xd09da4449ed78859` |
| 9 | `fmv.d.x` | neutral | `fmv.d.x f13, x8` |
| 10 | `li` | neutral | `li x8, 0x32008af415f826a7` |
| 11 | `fmv.d.x` | neutral | `fmv.d.x f14, x8` |
| 12 | `li` | neutral | `li x8, 0x4a063dcbf56f821f` |
| 13 | `fmv.d.x` | neutral | `fmv.d.x f15, x8` |
| 14 | `li` | neutral | `li x8, 0x44ed2ab3d9b2f73c` |
| 15 | `fmv.d.x` | neutral | `fmv.d.x f16, x8` |
| 16 | `li` | neutral | `li x8, 0x62895101cee4167c` |
| 17 | `fmv.d.x` | neutral | `fmv.d.x f17, x8` |
| 18 | `li` | neutral | `li x8, 0xa63bec3adc67c4e3` |
| 19 | `fmv.d.x` | neutral | `fmv.d.x f18, x8` |
| 20 | `li` | neutral | `li x8, 0x848ba0aa114ace48` |
| 21 | `fmv.d.x` | neutral | `fmv.d.x f19, x8` |
| 22 | `li` | neutral | `li x8, 0xb5e65b796ce5ab8b` |
| 23 | `fmv.d.x` | neutral | `fmv.d.x f20, x8` |
| 24 | `li` | neutral | `li x9, 0x8fffffb8` |
| 25 | `li` | neutral | `li x10, 0x8ec1c1b48a202c6` |
| 26 | `sd` | `boundary_value:int-zero` | `sd x10, 0(x9)` |
| 27 | `li` | neutral | `li x10, 0x9671a860ab56a718` |
| 28 | `sd` | `boundary_value:int-bitmask` | `sd x10, 8(x9)` |
| 29 | `li` | neutral | `li x10, 0x401bf8ce414838ed` |
| 30 | `sd` | `boundary_value:int-bitmask` | `sd x10, 16(x9)` |
| 31 | `li` | neutral | `li x10, 0x62eb5faaf43f4cb3` |
| 32 | `sd` | neutral | `sd x10, 24(x9)` |
| 33 | `li` | neutral | `li x10, 0xbbd8b5ea813371a8` |
| 34 | `sd` | `boundary_value:int-bitmask` | `sd x10, 32(x9)` |
| 35 | `li` | neutral | `li x10, 0xe81d9ee3a2830e6` |
| 36 | `sd` | neutral | `sd x10, 40(x9)` |
| 37 | `li` | neutral | `li x10, 0xc77fb7393c9b9334` |
| 38 | `sd` | neutral | `sd x10, 48(x9)` |
| 39 | `li` | neutral | `li x10, 0xc46760bf5fe13cae` |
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
| 62 | `fli.d` | `boundary_value:fp-literal-constant` | `fli.d f14, 0.4375` |
| 63 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 64 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 65 | `li` | neutral | `li x15, -2147483648 # SDModel boundary_value: integer boundary operand` |
| 66 | `c.and` | neutral | `c.and x15, x15` |
| 67 | `fli.s` | `boundary_value:fp-literal-constant` | `fli.s f20, 2.0` |
| 68 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 69 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 70 | `li` | neutral | `li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup` |
| 71 | `fmv.d.x` | neutral | `fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup` |
| 72 | `fcvt.l.d` | `boundary_value:fp-snan` | `fcvt.l.d x15, f17, dyn # Post data-sensitive cleanup` |
| 73 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 74 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-max` | `li x15, -1 # SDModel boundary_value: integer boundary operand` |
| 75 | `c.or` | `boundary_value:int-minus-one` | `c.or x15, x15` |
| 76 | `div` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` | `div x14, x17, x15` |
| 77 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup` |
| 78 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup` |
| 79 | `fmv.d.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup` |
| 80 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `li x8, 0 # Pseudo instruction for data-sensitive setup` |
| 81 | `fmv.d.x` | `boundary_value:int-zero` | `fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 82 | `feq.d` | `boundary_value:fp-zero` | `feq.d x16, f20, f13 # Post data-sensitive cleanup` |
| 83 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 84 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` | `li x15, 1 # SDModel boundary_value: integer boundary operand` |
| 85 | `xori` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `xori x17, x15, -1899` |
| 86 | `li` | neutral | `li x14, -2147483648 # SDModel boundary_value: integer boundary operand` |
| 87 | `fcvt.s.l` | `boundary_value:fp-qnan` | `fcvt.s.l f18, x14, rdn` |
| 88 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 89 | `li` | `boundary_value:int-zero` | `li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup` |
| 90 | `fmv.d.x` | `boundary_value:fp-zero` | `fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 91 | `fcvtmod.w.d` | `boundary_value:fp-qnan` | `fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup` |
| 92 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 93 | `li` | neutral | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 94 | `fmv.w.x` | neutral | `fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup` |
| 95 | `froundnx.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `froundnx.s f14, f16, rne # Post data-sensitive cleanup` |
| 96 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 97 | `li` | neutral | `li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup` |
| 98 | `fmv.d.x` | neutral | `fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup` |
| 99 | `froundnx.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `froundnx.d f17, f15, rup # Post data-sensitive cleanup` |
| 100 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 101 | `fence` | `exception_trigger:ordering-cache-or-privileged` | `fence i, ow` |
| 102 | `fsub.s` | `boundary_value:fp-zero` | `fsub.s f20, f13, f19, rtz` |
| 103 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 104 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 105 | `li` | neutral | `li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup` |
| 106 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup` |
| 107 | `fmax.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `fmax.d f14, f17, f16 # Post data-sensitive cleanup` |
| 108 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 109 | `remw` | neutral | `remw x19, x16, x16` |
| 110 | `li` | neutral | `li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup` |
| 111 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup` |
| 112 | `fcvtmod.w.d` | `boundary_value:fp-qnan` | `fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup` |
| 113 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 114 | `li` | neutral | `li x14, -2147483648 # SDModel boundary_value: integer boundary operand` |
| 115 | `mul` | neutral | `mul x16, x14, x14` |
| 116 | `fli.d` | `boundary_value:fp-literal-constant` | `fli.d f20, 3.0` |
| 117 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 118 | `srlw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `srlw x15, x13, x16` |
| 119 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-min` | `li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand` |
| 120 | `c.addiw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `c.addiw x13, 23` |
| 121 | `fadd.s` | `boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` | `fadd.s f17, f18, f13, dyn` |
| 122 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 123 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 124 | `li` | `boundary_value:int-zero` | `li x12, 2415919048` |
| 125 | `fsw` | `boundary_value:fp-qnan` | `fsw f17, 12(x12)` |
| 126 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 127 | `lui` | neutral | `lui x14, 479232` |
| 128 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `li x17, -9223372036854775808` |
| 129 | `li` | `boundary_value:int-minus-one` | `li x18, -1 # SDModel boundary_value: signed division overflow corner` |
| 130 | `rem` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `rem x18, x17, x18` |
| 131 | `c.mv` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `c.mv x17, x14` |
| 132 | `li` | `boundary_value:int-zero` | `li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access` |
| 133 | `fsw` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `fsw f14, 14(x10)` |
| 134 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 135 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand` |
| 136 | `c.sub` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `c.sub x15, x15` |
| 137 | `li` | `boundary_value:int-bitmask` | `li x16, 2147483647 # SDModel boundary_value: integer boundary operand` |
| 138 | `sraw` | neutral | `sraw x14, x16, x19` |
| 139 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup` |
| 140 | `li` | neutral | `li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup` |
| 141 | `fmv.d.x` | neutral | `fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup` |
| 142 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 1 # Pseudo instruction for data-sensitive setup` |
| 143 | `fmv.d.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup` |
| 144 | `fmin.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fmin.d f18, f20, f15 # Post data-sensitive cleanup` |
| 145 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 146 | `c.mv` | `boundary_value:int-zero` | `c.mv x19, x18` |
| 147 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand` |
| 148 | `mulhsu` | `boundary_value:int-bitmask` | `mulhsu x17, x19, x13` |
| 149 | `li` | neutral | `li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access` |
| 150 | `sh` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `sh x17, 4(x12)` |
| 151 | `fmaxm.s` | `boundary_value:fp-qnan` | `fmaxm.s f19, f16, f20` |
| 152 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 153 | `li` | `boundary_value:int-zero` | `li x15, 0 # SDModel boundary_value: integer boundary operand` |
| 154 | `mulhsu` | `boundary_value:int-zero` | `mulhsu x15, x15, x17` |
| 155 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `li x19, 0 # SDModel exception_trigger: divide-by-zero operand` |
| 156 | `divuw` | `boundary_value:int-zero` | `divuw x19, x15, x19` |
| 157 | `li` | neutral | `li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access` |
| 158 | `c.ldsp` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:trap` | `c.ldsp x20, 8(sp)` |
| 159 | `rem` | `boundary_value:int-zero` | `rem x16, x15, x16` |
| 160 | `sra` | `boundary_value:int-zero` | `sra x15, x20, x18` |
| 161 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 162 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 163 | `fnmadd.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fnmadd.s f15, f13, f16, f15, dyn # Post data-sensitive cleanup` |
| 164 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 165 | `li` | neutral | `li x8, 2139095041 # Pseudo instruction for data-sensitive setup` |
| 166 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup` |
| 167 | `froundnx.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `froundnx.s f17, f14, rup # Post data-sensitive cleanup` |
| 168 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 169 | `li` | `boundary_value:int-bitmask` | `li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand` |
| 170 | `srli` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `srli x19, x17, 43` |
| 171 | `fdiv.s` | `boundary_value:fp-qnan` | `fdiv.s f17, f15, f15, rne` |
| 172 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 173 | `fmax.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `fmax.s f16, f19, f14` |
| 174 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 175 | `li` | neutral | `li x13, -2147483648 # SDModel boundary_value: integer boundary operand` |
| 176 | `addw` | `boundary_value:int-bitmask` | `addw x17, x13, x16` |
| 177 | `c.addw` | neutral | `c.addw x13, x14` |
| 178 | `li` | neutral | `li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access` |
| 179 | `c.sdsp` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | `c.sdsp x15, 0(sp)` |
| 180 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 181 | `li` | neutral | `li x8, 2415919072` |
| 182 | `c.lw` | `boundary_value:int-bitmask` | `c.lw x14, 8(x8)` |
| 183 | `fmv.w.x` | `boundary_value:fp-qnan` | `fmv.w.x f17, x20` |
| 184 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 185 | `csrrwi` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `csrrwi x14, dscratch1, 7` |
| 186 | `fminm.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fminm.d f15, f19, f18` |
| 187 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 188 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 189 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x20, 1 # SDModel boundary_value: integer boundary operand` |
| 190 | `add` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `add x14, x20, x14` |
| 191 | `li` | neutral | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 192 | `fmv.w.x` | `boundary_value:fp-qnan` | `fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup` |
| 193 | `fsgnjx.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan`<br>`boundary_value:fp-subnormal` | `fsgnjx.s f14, f19, f18 # Post data-sensitive cleanup` |
| 194 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 195 | `fcvt.w.d` | `boundary_value:fp-subnormal` | `fcvt.w.d x17, f18, dyn` |
| 196 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 197 | `c.xor` | neutral | `c.xor x13, x14` |
| 198 | `fmin.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fmin.s f20, f18, f17` |
| 199 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 200 | `li` | neutral | `li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup` |
| 201 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 202 | `fcvt.s.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fcvt.s.d f19, f13, dyn # Post data-sensitive cleanup` |
| 203 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 204 | `li` | `boundary_value:int-zero` | `li x15, 0 # SDModel exception_trigger: divide-by-zero operand` |
| 205 | `div` | `boundary_value:int-zero` | `div x20, x15, x15` |
| 206 | `slliw` | neutral | `slliw x16, x18, 15` |
| 207 | `c.slli` | neutral | `c.slli x18, 44` |
| 208 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand` |
| 209 | `and` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `and x20, x14, x18` |
| 210 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 211 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 212 | `fence` | `exception_trigger:ordering-cache-or-privileged` | `fence irw, orw` |
| 213 | `feq.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `feq.s x15, f13, f14` |
| 214 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 215 | `li` | `boundary_value:int-zero` | `li x17, 0 # SDModel exception_trigger: divide-by-zero operand` |
| 216 | `remw` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | `remw x13, x19, x17` |
| 217 | `li` | neutral | `li x8, 2139095041 # Pseudo instruction for data-sensitive setup` |
| 218 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup` |
| 219 | `fnmsub.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `fnmsub.s f19, f17, f16, f19, dyn # Post data-sensitive cleanup` |
| 220 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 221 | `li` | `boundary_value:int-bitmask` | `li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand` |
| 222 | `c.mv` | `boundary_value:int-bitmask` | `c.mv x16, x16` |
| 223 | `li` | `boundary_value:int-minus-one` | `li x18, -1 # SDModel boundary_value: integer boundary operand` |
| 224 | `sraw` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `sraw x16, x18, x16` |
| 225 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 226 | `li` | neutral | `li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access` |
| 227 | `flw` | `boundary_value:fp-subnormal` | `flw f18, 7(x12)` |
| 228 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 229 | `fmaxm.d` | `boundary_value:fp-qnan` | `fmaxm.d f15, f20, f16` |
| 230 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 231 | `mulh` | neutral | `mulh x18, x18, x20` |
| 232 | `li` | neutral | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 233 | `fmv.w.x` | `boundary_value:fp-qnan` | `fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup` |
| 234 | `fclass.s` | `boundary_value:fp-qnan` | `fclass.s x13, f18 # Post data-sensitive cleanup` |
| 235 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 236 | `fclass.d` | `boundary_value:fp-qnan` | `fclass.d x17, f19` |
| 237 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 238 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup` |
| 239 | `li` | neutral | `li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup` |
| 240 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup` |
| 241 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 1 # Pseudo instruction for data-sensitive setup` |
| 242 | `fmv.d.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup` |
| 243 | `flt.d` | `boundary_value:fp-subnormal` | `flt.d x17, f14, f19 # Post data-sensitive cleanup` |
| 244 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 245 | `li` | neutral | `li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access` |
| 246 | `c.ldsp` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:trap` | `c.ldsp x20, 16(sp)` |
| 247 | `c.srai` | neutral | `c.srai x15, 41` |
| 248 | `li` | `boundary_value:int-zero` | `li x15, -2147483648 # SDModel boundary_value: integer boundary operand` |
| 249 | `c.srli` | neutral | `c.srli x15, 19` |
| 250 | `li` | neutral | `li x10, 2415919057` |
| 251 | `lw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `lw x19, 1(x10)` |
| 252 | `fsgnj.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fsgnj.d f14, f16, f14` |
| 253 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |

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
| 61 | `csrrs` | `fli.d` | `exception_trigger:csr-access` | `boundary_value:fp-literal-constant` |
| 62 | `fli.d` | `csrrs` | `boundary_value:fp-literal-constant` | `exception_trigger:csr-access` |
| 63 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 64 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 65 | `li` | `c.and` | neutral | neutral |
| 66 | `c.and` | `fli.s` | neutral | `boundary_value:fp-literal-constant` |
| 67 | `fli.s` | `csrrs` | `boundary_value:fp-literal-constant` | `exception_trigger:csr-access` |
| 68 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 69 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 70 | `li` | `fmv.d.x` | neutral | neutral |
| 71 | `fmv.d.x` | `fcvt.l.d` | neutral | `boundary_value:fp-snan` |
| 72 | `fcvt.l.d` | `csrrs` | `boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 73 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-max` |
| 74 | `li` | `c.or` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-max` | `boundary_value:int-minus-one` |
| 75 | `c.or` | `div` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` |
| 76 | `div` | `csrrw` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` | `exception_trigger:csr-access` |
| 77 | `csrrw` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 78 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 79 | `fmv.d.x` | `li` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` |
| 80 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `boundary_value:int-zero` |
| 81 | `fmv.d.x` | `feq.d` | `boundary_value:int-zero` | `boundary_value:fp-zero` |
| 82 | `feq.d` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 83 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` |
| 84 | `li` | `xori` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 85 | `xori` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | neutral |
| 86 | `li` | `fcvt.s.l` | neutral | `boundary_value:fp-qnan` |
| 87 | `fcvt.s.l` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 88 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 89 | `li` | `fmv.d.x` | `boundary_value:int-zero` | `boundary_value:fp-zero` |
| 90 | `fmv.d.x` | `fcvtmod.w.d` | `boundary_value:fp-zero` | `boundary_value:fp-qnan` |
| 91 | `fcvtmod.w.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 92 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 93 | `li` | `fmv.w.x` | neutral | neutral |
| 94 | `fmv.w.x` | `froundnx.s` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 95 | `froundnx.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 96 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 97 | `li` | `fmv.d.x` | neutral | neutral |
| 98 | `fmv.d.x` | `froundnx.d` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` |
| 99 | `froundnx.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 100 | `csrrs` | `fence` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 101 | `fence` | `fsub.s` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-zero` |
| 102 | `fsub.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 103 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 104 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 105 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 106 | `fmv.d.x` | `fmax.d` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` |
| 107 | `fmax.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 108 | `csrrs` | `remw` | `exception_trigger:csr-access` | neutral |
| 109 | `remw` | `li` | neutral | neutral |
| 110 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 111 | `fmv.d.x` | `fcvtmod.w.d` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan` |
| 112 | `fcvtmod.w.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 113 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 114 | `li` | `mul` | neutral | neutral |
| 115 | `mul` | `fli.d` | neutral | `boundary_value:fp-literal-constant` |
| 116 | `fli.d` | `csrrs` | `boundary_value:fp-literal-constant` | `exception_trigger:csr-access` |
| 117 | `csrrs` | `srlw` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 118 | `srlw` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-min` |
| 119 | `li` | `c.addiw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 120 | `c.addiw` | `fadd.s` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` |
| 121 | `fadd.s` | `csrrs` | `boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 122 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 123 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-zero` |
| 124 | `li` | `fsw` | `boundary_value:int-zero` | `boundary_value:fp-qnan` |
| 125 | `fsw` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 126 | `csrrs` | `lui` | `exception_trigger:csr-access` | neutral |
| 127 | `lui` | `li` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` |
| 128 | `li` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `boundary_value:int-minus-one` |
| 129 | `li` | `rem` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` |
| 130 | `rem` | `c.mv` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 131 | `c.mv` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-zero` |
| 132 | `li` | `fsw` | `boundary_value:int-zero` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 133 | `fsw` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `exception_trigger:csr-access` |
| 134 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 135 | `li` | `c.sub` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 136 | `c.sub` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask` |
| 137 | `li` | `sraw` | `boundary_value:int-bitmask` | neutral |
| 138 | `sraw` | `csrrw` | neutral | `exception_trigger:csr-access` |
| 139 | `csrrw` | `li` | `exception_trigger:csr-access` | neutral |
| 140 | `li` | `fmv.d.x` | neutral | neutral |
| 141 | `fmv.d.x` | `li` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 142 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 143 | `fmv.d.x` | `fmin.d` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 144 | `fmin.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 145 | `csrrs` | `c.mv` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 146 | `c.mv` | `li` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 147 | `li` | `mulhsu` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask` |
| 148 | `mulhsu` | `li` | `boundary_value:int-bitmask` | neutral |
| 149 | `li` | `sh` | neutral | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 150 | `sh` | `fmaxm.s` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `boundary_value:fp-qnan` |
| 151 | `fmaxm.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 152 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 153 | `li` | `mulhsu` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 154 | `mulhsu` | `li` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 155 | `li` | `divuw` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `boundary_value:int-zero` |
| 156 | `divuw` | `li` | `boundary_value:int-zero` | neutral |
| 157 | `li` | `c.ldsp` | neutral | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:trap` |
| 158 | `c.ldsp` | `rem` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:trap` | `boundary_value:int-zero` |
| 159 | `rem` | `sra` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 160 | `sra` | `li` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 161 | `li` | `fmv.w.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 162 | `fmv.w.x` | `fnmadd.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 163 | `fnmadd.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 164 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 165 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 166 | `fmv.w.x` | `froundnx.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` |
| 167 | `froundnx.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 168 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask` |
| 169 | `li` | `srli` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` |
| 170 | `srli` | `fdiv.s` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `boundary_value:fp-qnan` |
| 171 | `fdiv.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 172 | `csrrs` | `fmax.s` | `exception_trigger:csr-access` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` |
| 173 | `fmax.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 174 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 175 | `li` | `addw` | neutral | `boundary_value:int-bitmask` |
| 176 | `addw` | `c.addw` | `boundary_value:int-bitmask` | neutral |
| 177 | `c.addw` | `li` | neutral | neutral |
| 178 | `li` | `c.sdsp` | neutral | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` |
| 179 | `c.sdsp` | `fence.i` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | `exception_trigger:ordering-cache-or-privileged` |
| 180 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 181 | `li` | `c.lw` | neutral | `boundary_value:int-bitmask` |
| 182 | `c.lw` | `fmv.w.x` | `boundary_value:int-bitmask` | `boundary_value:fp-qnan` |
| 183 | `fmv.w.x` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 184 | `csrrs` | `csrrwi` | `exception_trigger:csr-access` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` |
| 185 | `csrrwi` | `fminm.d` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 186 | `fminm.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 187 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 188 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 189 | `li` | `add` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 190 | `add` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | neutral |
| 191 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan` |
| 192 | `fmv.w.x` | `fsgnjx.s` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan`<br>`boundary_value:fp-subnormal` |
| 193 | `fsgnjx.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 194 | `csrrs` | `fcvt.w.d` | `exception_trigger:csr-access` | `boundary_value:fp-subnormal` |
| 195 | `fcvt.w.d` | `csrrs` | `boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 196 | `csrrs` | `c.xor` | `exception_trigger:csr-access` | neutral |
| 197 | `c.xor` | `fmin.s` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 198 | `fmin.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 199 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 200 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 201 | `fmv.d.x` | `fcvt.s.d` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 202 | `fcvt.s.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 203 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 204 | `li` | `div` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 205 | `div` | `slliw` | `boundary_value:int-zero` | neutral |
| 206 | `slliw` | `c.slli` | neutral | neutral |
| 207 | `c.slli` | `li` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 208 | `li` | `and` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` |
| 209 | `and` | `fence.i` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `exception_trigger:ordering-cache-or-privileged` |
| 210 | `fence.i` | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `exception_trigger:ordering-cache-or-privileged` |
| 211 | `fence.i` | `fence` | `exception_trigger:ordering-cache-or-privileged` | `exception_trigger:ordering-cache-or-privileged` |
| 212 | `fence` | `feq.s` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 213 | `feq.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 214 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 215 | `li` | `remw` | `boundary_value:int-zero` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` |
| 216 | `remw` | `li` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | neutral |
| 217 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 218 | `fmv.w.x` | `fnmsub.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` |
| 219 | `fnmsub.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 220 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask` |
| 221 | `li` | `c.mv` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask` |
| 222 | `c.mv` | `li` | `boundary_value:int-bitmask` | `boundary_value:int-minus-one` |
| 223 | `li` | `sraw` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` |
| 224 | `sraw` | `fence.i` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `exception_trigger:ordering-cache-or-privileged` |
| 225 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 226 | `li` | `flw` | neutral | `boundary_value:fp-subnormal` |
| 227 | `flw` | `csrrs` | `boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 228 | `csrrs` | `fmaxm.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 229 | `fmaxm.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 230 | `csrrs` | `mulh` | `exception_trigger:csr-access` | neutral |
| 231 | `mulh` | `li` | neutral | neutral |
| 232 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan` |
| 233 | `fmv.w.x` | `fclass.s` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan` |
| 234 | `fclass.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 235 | `csrrs` | `fclass.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 236 | `fclass.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 237 | `csrrs` | `csrrw` | `exception_trigger:csr-access` | `exception_trigger:csr-access` |
| 238 | `csrrw` | `li` | `exception_trigger:csr-access` | neutral |
| 239 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 240 | `fmv.d.x` | `li` | `boundary_value:fp-qnan` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 241 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 242 | `fmv.d.x` | `flt.d` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-subnormal` |
| 243 | `flt.d` | `csrrs` | `boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 244 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 245 | `li` | `c.ldsp` | neutral | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:trap` |
| 246 | `c.ldsp` | `c.srai` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:trap` | neutral |
| 247 | `c.srai` | `li` | neutral | `boundary_value:int-zero` |
| 248 | `li` | `c.srli` | `boundary_value:int-zero` | neutral |
| 249 | `c.srli` | `li` | neutral | neutral |
| 250 | `li` | `lw` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 251 | `lw` | `fsgnj.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 252 | `fsgnj.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
