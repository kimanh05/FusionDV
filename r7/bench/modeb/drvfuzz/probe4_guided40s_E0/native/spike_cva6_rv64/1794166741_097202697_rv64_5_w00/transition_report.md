# SDModel Transition Report

| Item | Value |
| --- | --- |
| Reference implementation | Spike |
| States | 243 |
| Transitions | 242 |
| Unique transitions | 165 |

## Instruction States

| Index | Opcode | Predicates | Instruction |
| --- | --- | --- | --- |
| 0 | `li` | neutral | `li x13, 0x950765f7dbd53f8` |
| 1 | `li` | neutral | `li x14, 0x8f618fff1be23967` |
| 2 | `li` | neutral | `li x15, 0xf82e69c8868cd571` |
| 3 | `li` | neutral | `li x16, 0x2475fc73ccfdc461` |
| 4 | `li` | neutral | `li x17, 0xd060ca58a76705a8` |
| 5 | `li` | neutral | `li x18, 0x2056b89370c8ad8b` |
| 6 | `li` | neutral | `li x19, 0x3a886b8287859588` |
| 7 | `li` | neutral | `li x20, 0xb15dcf5971347419` |
| 8 | `li` | neutral | `li x8, 0x188a6f97d3570fd9` |
| 9 | `fmv.d.x` | neutral | `fmv.d.x f13, x8` |
| 10 | `li` | neutral | `li x8, 0x1a116ee1d99308f7` |
| 11 | `fmv.d.x` | neutral | `fmv.d.x f14, x8` |
| 12 | `li` | neutral | `li x8, 0xb1da58beb3e756fd` |
| 13 | `fmv.d.x` | neutral | `fmv.d.x f15, x8` |
| 14 | `li` | neutral | `li x8, 0xc84f8c1b9d7595e6` |
| 15 | `fmv.d.x` | neutral | `fmv.d.x f16, x8` |
| 16 | `li` | neutral | `li x8, 0x711b1df5925db23e` |
| 17 | `fmv.d.x` | neutral | `fmv.d.x f17, x8` |
| 18 | `li` | neutral | `li x8, 0xfe5f835104a10512` |
| 19 | `fmv.d.x` | neutral | `fmv.d.x f18, x8` |
| 20 | `li` | neutral | `li x8, 0xc0267ce76b70c71f` |
| 21 | `fmv.d.x` | neutral | `fmv.d.x f19, x8` |
| 22 | `li` | neutral | `li x8, 0xecc2925eb657fe56` |
| 23 | `fmv.d.x` | neutral | `fmv.d.x f20, x8` |
| 24 | `li` | neutral | `li x9, 0x8fffffb8` |
| 25 | `li` | neutral | `li x10, 0xa69c32da3e027412` |
| 26 | `sd` | `boundary_value:int-zero` | `sd x10, 0(x9)` |
| 27 | `li` | neutral | `li x10, 0xe405f75ce70ef2ba` |
| 28 | `sd` | `boundary_value:int-bitmask` | `sd x10, 8(x9)` |
| 29 | `li` | neutral | `li x10, 0xd330eed901bafeea` |
| 30 | `sd` | `boundary_value:int-bitmask` | `sd x10, 16(x9)` |
| 31 | `li` | neutral | `li x10, 0xb642a3ebe9d729a1` |
| 32 | `sd` | neutral | `sd x10, 24(x9)` |
| 33 | `li` | neutral | `li x10, 0xae96c0fdf3ec3a60` |
| 34 | `sd` | `boundary_value:int-bitmask` | `sd x10, 32(x9)` |
| 35 | `li` | neutral | `li x10, 0xaa19554410f78e40` |
| 36 | `sd` | neutral | `sd x10, 40(x9)` |
| 37 | `li` | neutral | `li x10, 0x5fc76a85d881cb4c` |
| 38 | `sd` | neutral | `sd x10, 48(x9)` |
| 39 | `li` | neutral | `li x10, 0x4701178b189fe24c` |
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
| 62 | `flt.d` | neutral | `flt.d x20, f15, f14` |
| 63 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 64 | `li` | neutral | `li x11, 2415919055` |
| 65 | `flw` | `boundary_value:fp-qnan`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `flw f18, 10(x11)` |
| 66 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 67 | `fadd.d` | `boundary_value:fp-qnan` | `fadd.d f19, f14, f18, rmm` |
| 68 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 69 | `li` | neutral | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 70 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup` |
| 71 | `fround.s` | `boundary_value:fp-qnan` | `fround.s f17, f19, rup # Post data-sensitive cleanup` |
| 72 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 73 | `li` | neutral | `li x11, 2415919042` |
| 74 | `fsw` | `boundary_value:fp-qnan` | `fsw f16, 6(x11)` |
| 75 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 76 | `li` | neutral | `li x14, 2147483647 # SDModel boundary_value: integer boundary operand` |
| 77 | `mulh` | neutral | `mulh x14, x14, x17` |
| 78 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 79 | `csrrwi` | `exception_trigger:csr-access` | `csrrwi x19, fflags, 22` |
| 80 | `li` | `boundary_value:int-zero` | `li x13, 0 # SDModel boundary_value: integer boundary operand` |
| 81 | `c.addw` | `boundary_value:int-zero` | `c.addw x13, x13` |
| 82 | `li` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `li x14, -1 # SDModel boundary_value: integer boundary operand` |
| 83 | `c.addw` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `c.addw x13, x14` |
| 84 | `li` | `boundary_value:int-bitmask` | `li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand` |
| 85 | `sltiu` | `boundary_value:int-bitmask` | `sltiu x19, x20, -1928` |
| 86 | `csrrsi` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `csrrsi x17, instret, 13` |
| 87 | `fnmadd.s` | `boundary_value:fp-qnan` | `fnmadd.s f15, f19, f14, f19, rtz` |
| 88 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 89 | `li` | neutral | `li x2, 2415919034` |
| 90 | `c.sdsp` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | `c.sdsp x18, 0(sp)` |
| 91 | `c.add` | `boundary_value:int-minus-one` | `c.add x13, x18` |
| 92 | `fcvtmod.w.d` | neutral | `fcvtmod.w.d x18, f20, rtz` |
| 93 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 94 | `div` | neutral | `div x13, x15, x13` |
| 95 | `sraiw` | neutral | `sraiw x18, x17, 12` |
| 96 | `fminm.s` | `boundary_value:fp-qnan` | `fminm.s f17, f14, f19` |
| 97 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 98 | `fltq.s` | `boundary_value:fp-qnan` | `fltq.s x19, f16, f20` |
| 99 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 100 | `mulw` | neutral | `mulw x15, x13, x14` |
| 101 | `li` | `boundary_value:int-bitmask` | `li x20, 2147483647 # SDModel boundary_value: integer boundary operand` |
| 102 | `mul` | neutral | `mul x20, x20, x16` |
| 103 | `fclass.d` | neutral | `fclass.d x14, f16` |
| 104 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 105 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 106 | `fminm.d` | `boundary_value:fp-qnan` | `fminm.d f14, f16, f15` |
| 107 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 108 | `c.and` | neutral | `c.and x15, x13` |
| 109 | `fnmadd.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fnmadd.s f14, f16, f19, f15, rne` |
| 110 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 111 | `li` | `boundary_value:int-bitmask` | `li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand` |
| 112 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `fmv.w.x f14, x16` |
| 113 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 114 | `fsqrt.s` | `boundary_value:fp-qnan` | `fsqrt.s f13, f17, dyn` |
| 115 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 116 | `li` | neutral | `li x8, 2139095041 # Pseudo instruction for data-sensitive setup` |
| 117 | `fmv.w.x` | `boundary_value:fp-qnan` | `fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup` |
| 118 | `fmadd.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `fmadd.s f19, f14, f16, f20, dyn # Post data-sensitive cleanup` |
| 119 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 120 | `li` | neutral | `li x2, 2415919044` |
| 121 | `c.sdsp` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | `c.sdsp x15, 0(sp)` |
| 122 | `mulhu` | `boundary_value:int-bitmask` | `mulhu x19, x15, x16` |
| 123 | `fadd.s` | `boundary_value:fp-qnan` | `fadd.s f17, f17, f17, rup` |
| 124 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 125 | `li` | neutral | `li x15, -2147483648 # SDModel boundary_value: integer boundary operand` |
| 126 | `c.add` | neutral | `c.add x20, x15` |
| 127 | `c.lui` | neutral | `c.lui x18, 0xffffb` |
| 128 | `li` | neutral | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 129 | `fmv.w.x` | `boundary_value:fp-qnan` | `fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup` |
| 130 | `fcvt.w.s` | `boundary_value:fp-qnan` | `fcvt.w.s x13, f16, rtz # Post data-sensitive cleanup` |
| 131 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 132 | `xori` | neutral | `xori x15, x13, 325` |
| 133 | `fnmsub.d` | `boundary_value:fp-qnan` | `fnmsub.d f13, f20, f16, f20, rup` |
| 134 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 135 | `li` | `boundary_value:int-zero` | `li x18, 0 # SDModel exception_trigger: divide-by-zero operand` |
| 136 | `divu` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | `divu x14, x20, x18` |
| 137 | `csrrci` | `exception_trigger:csr-access` | `csrrci x20, mcause, 5` |
| 138 | `fmsub.s` | `boundary_value:fp-qnan` | `fmsub.s f18, f20, f18, f17, dyn` |
| 139 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 140 | `li` | `boundary_value:int-minus-one` | `li x13, -1 # SDModel boundary_value: integer boundary operand` |
| 141 | `c.srai` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `c.srai x13, 4` |
| 142 | `fmaxm.d` | `boundary_value:fp-qnan` | `fmaxm.d f15, f13, f19` |
| 143 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 144 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand` |
| 145 | `addiw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `addiw x17, x18, 432` |
| 146 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 147 | `fleq.s` | `boundary_value:fp-qnan` | `fleq.s x16, f19, f17` |
| 148 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 149 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `li x17, -9223372036854775808` |
| 150 | `li` | `boundary_value:int-minus-one` | `li x14, -1 # SDModel boundary_value: signed division overflow corner` |
| 151 | `div` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `div x14, x17, x14` |
| 152 | `c.nop` | neutral | `c.nop` |
| 153 | `li` | `boundary_value:int-zero` | `li x15, 0 # SDModel exception_trigger: divide-by-zero operand` |
| 154 | `remu` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `remu x18, x18, x15` |
| 155 | `fence.tso` | `exception_trigger:ordering-cache-or-privileged` | `fence.tso` |
| 156 | `li` | `boundary_value:int-zero` | `li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access` |
| 157 | `lbu` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `lbu x18, 4(x12)` |
| 158 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 159 | `li` | neutral | `li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access` |
| 160 | `fsd` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `fsd f14, 1(x8)` |
| 161 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 162 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 163 | `lui` | `boundary_value:int-zero` | `lui x15, 684032` |
| 164 | `fmin.d` | `boundary_value:fp-qnan` | `fmin.d f16, f15, f18` |
| 165 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 166 | `li` | neutral | `li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access` |
| 167 | `fld` | `boundary_value:fp-qnan`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `fld f18, 14(x12)` |
| 168 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 169 | `c.subw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `c.subw x14, x13` |
| 170 | `fcvt.s.lu` | `boundary_value:fp-zero` | `fcvt.s.lu f15, x14, rup` |
| 171 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 172 | `li` | `boundary_value:int-zero` | `li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access` |
| 173 | `ld` | `exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `ld x16, 3(x10)` |
| 174 | `li` | `boundary_value:int-bitmask` | `li x13, 2` |
| 175 | `csrrc` | `exception_trigger:csr-access` | `csrrc x15, frm, x13` |
| 176 | `li` | neutral | `li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup` |
| 177 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 178 | `fcvt.s.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fcvt.s.d f19, f13, rdn # Post data-sensitive cleanup` |
| 179 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 180 | `li` | neutral | `li x12, 2415919054` |
| 181 | `fsd` | `boundary_value:fp-qnan`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `fsd f17, 14(x12)` |
| 182 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 183 | `rem` | `boundary_value:int-zero` | `rem x20, x20, x14` |
| 184 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `li x19, -9223372036854775808` |
| 185 | `li` | `boundary_value:int-minus-one` | `li x13, -1 # SDModel boundary_value: signed division overflow corner` |
| 186 | `divw` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `divw x13, x19, x13` |
| 187 | `c.lui` | neutral | `c.lui x14, 0xfffe3` |
| 188 | `fdiv.s` | `boundary_value:fp-qnan` | `fdiv.s f19, f19, f17, rup` |
| 189 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 190 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `li x16, -9223372036854775808` |
| 191 | `li` | `boundary_value:int-minus-one` | `li x14, -1 # SDModel boundary_value: signed division overflow corner` |
| 192 | `divu` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `divu x15, x16, x14` |
| 193 | `li` | `boundary_value:int-bitmask` | `li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand` |
| 194 | `fcvt.d.w` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `fcvt.d.w f19, x18` |
| 195 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 196 | `fminm.d` | `boundary_value:fp-qnan` | `fminm.d f19, f14, f20` |
| 197 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 198 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` | `li x14, 1 # SDModel boundary_value: integer boundary operand` |
| 199 | `srlw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `srlw x18, x14, x15` |
| 200 | `fli.d` | `boundary_value:fp-literal-constant` | `fli.d f16, 0x1.0p-15` |
| 201 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 202 | `fmaxm.d` | `boundary_value:fp-qnan` | `fmaxm.d f20, f19, f14` |
| 203 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 204 | `sllw` | neutral | `sllw x19, x20, x20` |
| 205 | `li` | neutral | `li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup` |
| 206 | `fmv.d.x` | neutral | `fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup` |
| 207 | `fsgnjn.d` | `boundary_value:fp-qnan` | `fsgnjn.d f15, f16, f14 # Post data-sensitive cleanup` |
| 208 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 209 | `fsgnjx.d` | `boundary_value:fp-qnan` | `fsgnjx.d f18, f13, f13` |
| 210 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 211 | `li` | `boundary_value:int-minus-one` | `li x2, -1 # SDModel boundary_value: integer boundary operand` |
| 212 | `c.addi16sp` | `boundary_value:int-bitmask` | `c.addi16sp sp, 16` |
| 213 | `li` | `boundary_value:int-minus-one` | `li x15, -1 # SDModel boundary_value: integer boundary operand` |
| 214 | `or` | `boundary_value:int-minus-one` | `or x17, x15, x20` |
| 215 | `li` | `boundary_value:int-bitmask` | `li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand` |
| 216 | `c.xor` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `c.xor x13, x14` |
| 217 | `csrrwi` | `exception_trigger:csr-access` | `csrrwi x18, mcause, 10` |
| 218 | `csrrci` | `exception_trigger:csr-access` | `csrrci x18, mcause, 8` |
| 219 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `li x16, 0 # SDModel boundary_value: integer boundary operand` |
| 220 | `srli` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `srli x13, x16, 2` |
| 221 | `slt` | neutral | `slt x20, x19, x20` |
| 222 | `li` | neutral | `li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access` |
| 223 | `c.swsp` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | `c.swsp x16, 12(sp)` |
| 224 | `li` | neutral | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 225 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup` |
| 226 | `fround.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fround.s f15, f16, rup # Post data-sensitive cleanup` |
| 227 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 228 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 229 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 230 | `li` | `boundary_value:int-zero` | `li x9, 2415919040` |
| 231 | `sb` | `boundary_value:int-minus-one` | `sb x17, 15(x9)` |
| 232 | `or` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `or x14, x16, x13` |
| 233 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 234 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 235 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x19, 1 # SDModel boundary_value: integer boundary operand` |
| 236 | `mulw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-zero` | `mulw x20, x19, x14` |
| 237 | `fcvt.s.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fcvt.s.d f16, f13, dyn` |
| 238 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 239 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand` |
| 240 | `c.srli` | `boundary_value:int-bitmask` | `c.srli x15, 21` |
| 241 | `li` | `boundary_value:int-zero` | `li x19, 0 # SDModel boundary_value: integer boundary operand` |
| 242 | `fcvt.s.w` | `boundary_value:fp-zero`<br>`boundary_value:int-zero` | `fcvt.s.w f19, x19, dyn` |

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
| 61 | `csrrs` | `flt.d` | `exception_trigger:csr-access` | neutral |
| 62 | `flt.d` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 63 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 64 | `li` | `flw` | neutral | `boundary_value:fp-qnan`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 65 | `flw` | `csrrs` | `boundary_value:fp-qnan`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `exception_trigger:csr-access` |
| 66 | `csrrs` | `fadd.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 67 | `fadd.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 68 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 69 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 70 | `fmv.w.x` | `fround.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `boundary_value:fp-qnan` |
| 71 | `fround.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 72 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 73 | `li` | `fsw` | neutral | `boundary_value:fp-qnan` |
| 74 | `fsw` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 75 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 76 | `li` | `mulh` | neutral | neutral |
| 77 | `mulh` | `fence.i` | neutral | `exception_trigger:ordering-cache-or-privileged` |
| 78 | `fence.i` | `csrrwi` | `exception_trigger:ordering-cache-or-privileged` | `exception_trigger:csr-access` |
| 79 | `csrrwi` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 80 | `li` | `c.addw` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 81 | `c.addw` | `li` | `boundary_value:int-zero` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` |
| 82 | `li` | `c.addw` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` |
| 83 | `c.addw` | `li` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask` |
| 84 | `li` | `sltiu` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask` |
| 85 | `sltiu` | `csrrsi` | `boundary_value:int-bitmask` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` |
| 86 | `csrrsi` | `fnmadd.s` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `boundary_value:fp-qnan` |
| 87 | `fnmadd.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 88 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 89 | `li` | `c.sdsp` | neutral | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` |
| 90 | `c.sdsp` | `c.add` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | `boundary_value:int-minus-one` |
| 91 | `c.add` | `fcvtmod.w.d` | `boundary_value:int-minus-one` | neutral |
| 92 | `fcvtmod.w.d` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 93 | `csrrs` | `div` | `exception_trigger:csr-access` | neutral |
| 94 | `div` | `sraiw` | neutral | neutral |
| 95 | `sraiw` | `fminm.s` | neutral | `boundary_value:fp-qnan` |
| 96 | `fminm.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 97 | `csrrs` | `fltq.s` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 98 | `fltq.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 99 | `csrrs` | `mulw` | `exception_trigger:csr-access` | neutral |
| 100 | `mulw` | `li` | neutral | `boundary_value:int-bitmask` |
| 101 | `li` | `mul` | `boundary_value:int-bitmask` | neutral |
| 102 | `mul` | `fclass.d` | neutral | neutral |
| 103 | `fclass.d` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 104 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 105 | `fence.i` | `fminm.d` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-qnan` |
| 106 | `fminm.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 107 | `csrrs` | `c.and` | `exception_trigger:csr-access` | neutral |
| 108 | `c.and` | `fnmadd.s` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 109 | `fnmadd.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 110 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask` |
| 111 | `li` | `fmv.w.x` | `boundary_value:int-bitmask` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` |
| 112 | `fmv.w.x` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `exception_trigger:csr-access` |
| 113 | `csrrs` | `fsqrt.s` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 114 | `fsqrt.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 115 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 116 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan` |
| 117 | `fmv.w.x` | `fmadd.s` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` |
| 118 | `fmadd.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 119 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 120 | `li` | `c.sdsp` | neutral | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` |
| 121 | `c.sdsp` | `mulhu` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | `boundary_value:int-bitmask` |
| 122 | `mulhu` | `fadd.s` | `boundary_value:int-bitmask` | `boundary_value:fp-qnan` |
| 123 | `fadd.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 124 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 125 | `li` | `c.add` | neutral | neutral |
| 126 | `c.add` | `c.lui` | neutral | neutral |
| 127 | `c.lui` | `li` | neutral | neutral |
| 128 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan` |
| 129 | `fmv.w.x` | `fcvt.w.s` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan` |
| 130 | `fcvt.w.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 131 | `csrrs` | `xori` | `exception_trigger:csr-access` | neutral |
| 132 | `xori` | `fnmsub.d` | neutral | `boundary_value:fp-qnan` |
| 133 | `fnmsub.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 134 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 135 | `li` | `divu` | `boundary_value:int-zero` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` |
| 136 | `divu` | `csrrci` | `boundary_value:int-zero`<br>`exception_trigger:divide-by-zero` | `exception_trigger:csr-access` |
| 137 | `csrrci` | `fmsub.s` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 138 | `fmsub.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 139 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-minus-one` |
| 140 | `li` | `c.srai` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` |
| 141 | `c.srai` | `fmaxm.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `boundary_value:fp-qnan` |
| 142 | `fmaxm.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 143 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 144 | `li` | `addiw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 145 | `addiw` | `fence.i` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `exception_trigger:ordering-cache-or-privileged` |
| 146 | `fence.i` | `fleq.s` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-qnan` |
| 147 | `fleq.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 148 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 149 | `li` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-minus-one` |
| 150 | `li` | `div` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` |
| 151 | `div` | `c.nop` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | neutral |
| 152 | `c.nop` | `li` | neutral | `boundary_value:int-zero` |
| 153 | `li` | `remu` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` |
| 154 | `remu` | `fence.tso` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max`<br>`boundary_value:int-zero` | `exception_trigger:ordering-cache-or-privileged` |
| 155 | `fence.tso` | `li` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-zero` |
| 156 | `li` | `lbu` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 157 | `lbu` | `fence.i` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `exception_trigger:ordering-cache-or-privileged` |
| 158 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 159 | `li` | `fsd` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 160 | `fsd` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `exception_trigger:csr-access` |
| 161 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 162 | `fence.i` | `lui` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-zero` |
| 163 | `lui` | `fmin.d` | `boundary_value:int-zero` | `boundary_value:fp-qnan` |
| 164 | `fmin.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 165 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 166 | `li` | `fld` | neutral | `boundary_value:fp-qnan`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 167 | `fld` | `csrrs` | `boundary_value:fp-qnan`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `exception_trigger:csr-access` |
| 168 | `csrrs` | `c.subw` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 169 | `c.subw` | `fcvt.s.lu` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:fp-zero` |
| 170 | `fcvt.s.lu` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 171 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 172 | `li` | `ld` | `boundary_value:int-zero` | `exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 173 | `ld` | `li` | `exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `boundary_value:int-bitmask` |
| 174 | `li` | `csrrc` | `boundary_value:int-bitmask` | `exception_trigger:csr-access` |
| 175 | `csrrc` | `li` | `exception_trigger:csr-access` | neutral |
| 176 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 177 | `fmv.d.x` | `fcvt.s.d` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 178 | `fcvt.s.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 179 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 180 | `li` | `fsd` | neutral | `boundary_value:fp-qnan`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 181 | `fsd` | `csrrs` | `boundary_value:fp-qnan`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `exception_trigger:csr-access` |
| 182 | `csrrs` | `rem` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 183 | `rem` | `li` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 184 | `li` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-minus-one` |
| 185 | `li` | `divw` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` |
| 186 | `divw` | `c.lui` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | neutral |
| 187 | `c.lui` | `fdiv.s` | neutral | `boundary_value:fp-qnan` |
| 188 | `fdiv.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 189 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 190 | `li` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-minus-one` |
| 191 | `li` | `divu` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` |
| 192 | `divu` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask` |
| 193 | `li` | `fcvt.d.w` | `boundary_value:int-bitmask` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` |
| 194 | `fcvt.d.w` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `exception_trigger:csr-access` |
| 195 | `csrrs` | `fminm.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 196 | `fminm.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 197 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` |
| 198 | `li` | `srlw` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 199 | `srlw` | `fli.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-literal-constant` |
| 200 | `fli.d` | `csrrs` | `boundary_value:fp-literal-constant` | `exception_trigger:csr-access` |
| 201 | `csrrs` | `fmaxm.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 202 | `fmaxm.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 203 | `csrrs` | `sllw` | `exception_trigger:csr-access` | neutral |
| 204 | `sllw` | `li` | neutral | neutral |
| 205 | `li` | `fmv.d.x` | neutral | neutral |
| 206 | `fmv.d.x` | `fsgnjn.d` | neutral | `boundary_value:fp-qnan` |
| 207 | `fsgnjn.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 208 | `csrrs` | `fsgnjx.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 209 | `fsgnjx.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 210 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-minus-one` |
| 211 | `li` | `c.addi16sp` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask` |
| 212 | `c.addi16sp` | `li` | `boundary_value:int-bitmask` | `boundary_value:int-minus-one` |
| 213 | `li` | `or` | `boundary_value:int-minus-one` | `boundary_value:int-minus-one` |
| 214 | `or` | `li` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask` |
| 215 | `li` | `c.xor` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 216 | `c.xor` | `csrrwi` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `exception_trigger:csr-access` |
| 217 | `csrrwi` | `csrrci` | `exception_trigger:csr-access` | `exception_trigger:csr-access` |
| 218 | `csrrci` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` |
| 219 | `li` | `srli` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 220 | `srli` | `slt` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | neutral |
| 221 | `slt` | `li` | neutral | neutral |
| 222 | `li` | `c.swsp` | neutral | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` |
| 223 | `c.swsp` | `li` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | neutral |
| 224 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 225 | `fmv.w.x` | `fround.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 226 | `fround.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 227 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 228 | `fence.i` | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `exception_trigger:ordering-cache-or-privileged` |
| 229 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-zero` |
| 230 | `li` | `sb` | `boundary_value:int-zero` | `boundary_value:int-minus-one` |
| 231 | `sb` | `or` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 232 | `or` | `fence.i` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `exception_trigger:ordering-cache-or-privileged` |
| 233 | `fence.i` | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `exception_trigger:ordering-cache-or-privileged` |
| 234 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 235 | `li` | `mulw` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-zero` |
| 236 | `mulw` | `fcvt.s.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-zero` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 237 | `fcvt.s.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 238 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` |
| 239 | `li` | `c.srli` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `boundary_value:int-bitmask` |
| 240 | `c.srli` | `li` | `boundary_value:int-bitmask` | `boundary_value:int-zero` |
| 241 | `li` | `fcvt.s.w` | `boundary_value:int-zero` | `boundary_value:fp-zero`<br>`boundary_value:int-zero` |
