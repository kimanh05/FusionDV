# SDModel Transition Report

| Item | Value |
| --- | --- |
| Reference implementation | Spike |
| States | 264 |
| Transitions | 263 |
| Unique transitions | 189 |

## Instruction States

| Index | Opcode | Predicates | Instruction |
| --- | --- | --- | --- |
| 0 | `li` | neutral | `li x13, 0x2b493d0c09cece1b` |
| 1 | `li` | neutral | `li x14, 0x6e81a0aabce0ff76` |
| 2 | `li` | neutral | `li x15, 0x939134f94bd8235` |
| 3 | `li` | neutral | `li x16, 0x34dcadef5506a707` |
| 4 | `li` | neutral | `li x17, 0xee866c43da3af` |
| 5 | `li` | neutral | `li x18, 0xc30c631685f69a04` |
| 6 | `li` | neutral | `li x19, 0x7bc993a79352eca3` |
| 7 | `li` | neutral | `li x20, 0xfa884f5c5566f25b` |
| 8 | `li` | neutral | `li x8, 0x6a44b0539eb9e6bb` |
| 9 | `fmv.d.x` | neutral | `fmv.d.x f13, x8` |
| 10 | `li` | neutral | `li x8, 0x6836984a8c21793c` |
| 11 | `fmv.d.x` | neutral | `fmv.d.x f14, x8` |
| 12 | `li` | neutral | `li x8, 0xa33868b35ccbeb22` |
| 13 | `fmv.d.x` | neutral | `fmv.d.x f15, x8` |
| 14 | `li` | neutral | `li x8, 0x96ec348e8b5b8478` |
| 15 | `fmv.d.x` | neutral | `fmv.d.x f16, x8` |
| 16 | `li` | neutral | `li x8, 0xe73f41900921c1d` |
| 17 | `fmv.d.x` | neutral | `fmv.d.x f17, x8` |
| 18 | `li` | neutral | `li x8, 0xba435ebea026bd26` |
| 19 | `fmv.d.x` | neutral | `fmv.d.x f18, x8` |
| 20 | `li` | neutral | `li x8, 0x15c1e0215d1b7b96` |
| 21 | `fmv.d.x` | neutral | `fmv.d.x f19, x8` |
| 22 | `li` | neutral | `li x8, 0x5bf3661fdecb3beb` |
| 23 | `fmv.d.x` | neutral | `fmv.d.x f20, x8` |
| 24 | `li` | neutral | `li x9, 0x8fffffb8` |
| 25 | `li` | neutral | `li x10, 0x2a70b8bed27ca324` |
| 26 | `sd` | `boundary_value:int-zero` | `sd x10, 0(x9)` |
| 27 | `li` | neutral | `li x10, 0x773717258d5a8f01` |
| 28 | `sd` | `boundary_value:int-bitmask` | `sd x10, 8(x9)` |
| 29 | `li` | neutral | `li x10, 0xbe7532d89c11e145` |
| 30 | `sd` | `boundary_value:int-bitmask` | `sd x10, 16(x9)` |
| 31 | `li` | neutral | `li x10, 0xb927863a7ce4992f` |
| 32 | `sd` | neutral | `sd x10, 24(x9)` |
| 33 | `li` | neutral | `li x10, 0x55189bcd7d4866c7` |
| 34 | `sd` | `boundary_value:int-bitmask` | `sd x10, 32(x9)` |
| 35 | `li` | neutral | `li x10, 0x851a385db98050bd` |
| 36 | `sd` | neutral | `sd x10, 40(x9)` |
| 37 | `li` | neutral | `li x10, 0x603964f4a36b7ce8` |
| 38 | `sd` | neutral | `sd x10, 48(x9)` |
| 39 | `li` | neutral | `li x10, 0x22474fcff5b111fe` |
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
| 62 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 63 | `divu` | `boundary_value:int-zero` | `divu x19, x14, x20` |
| 64 | `li` | neutral | `li x8, 2139095041 # Pseudo instruction for data-sensitive setup` |
| 65 | `fmv.w.x` | neutral | `fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup` |
| 66 | `froundnx.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `froundnx.s f18, f20, dyn # Post data-sensitive cleanup` |
| 67 | `csrrs` | `exception_trigger:csr-access` | `csrrs x17, fflags, x0` |
| 68 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 69 | `fmax.d` | neutral | `fmax.d f13, f17, f15` |
| 70 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 71 | `li` | neutral | `li x16, 2147483647 # SDModel boundary_value: integer boundary operand` |
| 72 | `subw` | neutral | `subw x20, x16, x16` |
| 73 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x14, 1 # SDModel boundary_value: integer boundary operand` |
| 74 | `c.srai` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `c.srai x14, 9` |
| 75 | `c.nop` | neutral | `c.nop` |
| 76 | `c.ebreak` | `exception_trigger:cause:0x3`<br>`exception_trigger:system-or-privileged`<br>`exception_trigger:trap` | `c.ebreak` |
| 77 | `li` | `boundary_value:int-minus-one` | `li x2, -1 # SDModel boundary_value: integer boundary operand` |
| 78 | `c.addi16sp` | `boundary_value:int-bitmask` | `c.addi16sp sp, 16` |
| 79 | `fmaxm.s` | `boundary_value:fp-snan` | `fmaxm.s f20, f20, f14` |
| 80 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 81 | `li` | neutral | `li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup` |
| 82 | `fmv.d.x` | neutral | `fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 83 | `fclass.d` | `boundary_value:fp-qnan` | `fclass.d x20, f13 # Post data-sensitive cleanup` |
| 84 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 85 | `fmadd.s` | `boundary_value:fp-zero` | `fmadd.s f17, f19, f19, f16, dyn` |
| 86 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 87 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup` |
| 88 | `li` | neutral | `li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup` |
| 89 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 90 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 1 # Pseudo instruction for data-sensitive setup` |
| 91 | `fmv.d.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup` |
| 92 | `flt.d` | `boundary_value:fp-subnormal` | `flt.d x17, f13, f20 # Post data-sensitive cleanup` |
| 93 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 94 | `li` | `boundary_value:int-zero` | `li x14, 0 # SDModel boundary_value: integer boundary operand` |
| 95 | `sltiu` | `boundary_value:int-zero` | `sltiu x17, x14, 1738` |
| 96 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup` |
| 97 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 8388607 # Pseudo instruction for data-sensitive setup` |
| 98 | `fmv.w.x` | neutral | `fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup` |
| 99 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 1 # Pseudo instruction for data-sensitive setup` |
| 100 | `fmv.w.x` | `boundary_value:fp-subnormal`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup` |
| 101 | `fsub.s` | `boundary_value:fp-subnormal` | `fsub.s f15, f15, f20, rup # Post data-sensitive cleanup` |
| 102 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 103 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `li x16, -9223372036854775808` |
| 104 | `li` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `li x19, -1 # SDModel boundary_value: signed division overflow corner` |
| 105 | `remu` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `remu x20, x16, x19` |
| 106 | `fminm.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fminm.d f13, f20, f19` |
| 107 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 108 | `li` | neutral | `li x2, 2415919048` |
| 109 | `c.sdsp` | `boundary_value:int-bitmask` | `c.sdsp x14, 8(sp)` |
| 110 | `fmadd.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmadd.d f14, f18, f14, f16, rup` |
| 111 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 112 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 113 | `fmv.w.x` | `boundary_value:fp-zero` | `fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup` |
| 114 | `fcvt.lu.s` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fcvt.lu.s x17, f16, rdn # Post data-sensitive cleanup` |
| 115 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 116 | `li` | `boundary_value:int-zero` | `li x18, 0` |
| 117 | `csrrc` | `exception_trigger:csr-access` | `csrrc x17, frm, x18` |
| 118 | `li` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `li x18, -1 # SDModel boundary_value: integer boundary operand` |
| 119 | `sltu` | `boundary_value:int-minus-one` | `sltu x15, x18, x13` |
| 120 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 121 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand` |
| 122 | `mul` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `mul x17, x18, x19` |
| 123 | `fclass.d` | `boundary_value:fp-qnan` | `fclass.d x19, f17` |
| 124 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 125 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `li x13, -9223372036854775808` |
| 126 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `li x20, -1 # SDModel boundary_value: signed division overflow corner` |
| 127 | `divu` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `divu x16, x13, x20` |
| 128 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup` |
| 129 | `li` | `boundary_value:int-bitmask` | `li x8, 2147483648 # Pseudo instruction for data-sensitive setup` |
| 130 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup` |
| 131 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `li x8, 0 # Pseudo instruction for data-sensitive setup` |
| 132 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero`<br>`boundary_value:int-zero` | `fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 133 | `fsgnjx.s` | `boundary_value:fp-zero` | `fsgnjx.s f13, f17, f13 # Post data-sensitive cleanup` |
| 134 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 135 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 136 | `add` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `add x17, x20, x17` |
| 137 | `fmul.s` | `boundary_value:fp-zero` | `fmul.s f17, f17, f13, rtz` |
| 138 | `csrrs` | `exception_trigger:csr-access` | `csrrs x15, fflags, x0` |
| 139 | `fnmadd.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` | `fnmadd.s f20, f17, f16, f18, rdn` |
| 140 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 141 | `fmin.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmin.s f14, f16, f20` |
| 142 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 143 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup` |
| 144 | `li` | `boundary_value:int-zero` | `li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup` |
| 145 | `fmv.d.x` | `boundary_value:fp-qnan` | `fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup` |
| 146 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 1 # Pseudo instruction for data-sensitive setup` |
| 147 | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup` |
| 148 | `fmin.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fmin.d f20, f17, f19 # Post data-sensitive cleanup` |
| 149 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 150 | `li` | neutral | `li x18, 2147483647 # SDModel boundary_value: integer boundary operand` |
| 151 | `srli` | neutral | `srli x15, x18, 36` |
| 152 | `fadd.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fadd.d f13, f16, f20, dyn` |
| 153 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 154 | `addiw` | neutral | `addiw x16, x13, -1198` |
| 155 | `csrrci` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `csrrci x19, instret, 23` |
| 156 | `c.li` | neutral | `c.li x14, -8` |
| 157 | `fmadd.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fmadd.d f15, f13, f20, f20, rne` |
| 158 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 159 | `li` | neutral | `li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access` |
| 160 | `fld` | `boundary_value:fp-subnormal`<br>`boundary_value:int-zero`<br>`boundary_value:memory-edge` | `fld f19, 0(x11)` |
| 161 | `csrrs` | `exception_trigger:csr-access` | `csrrs x20, fflags, x0` |
| 162 | `ori` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `ori x17, x18, 358` |
| 163 | `li` | `boundary_value:int-minus-one` | `li x14, -1 # SDModel boundary_value: integer boundary operand` |
| 164 | `mulhu` | `boundary_value:int-minus-one` | `mulhu x16, x14, x13` |
| 165 | `fmv.x.w` | `boundary_value:fp-qnan` | `fmv.x.w x19, f14` |
| 166 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 167 | `li` | neutral | `li x18, 3410735276975450787` |
| 168 | `csrrs` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `csrrs x16, mtval2, x18` |
| 169 | `li` | neutral | `li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access` |
| 170 | `c.lwsp` | `boundary_value:int-bitmask` | `c.lwsp x16, 8(sp)` |
| 171 | `fcvt.s.l` | `boundary_value:fp-qnan` | `fcvt.s.l f14, x13, rmm` |
| 172 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 173 | `li` | neutral | `li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access` |
| 174 | `c.lwsp` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `c.lwsp x14, 8(sp)` |
| 175 | `li` | `boundary_value:int-bitmask` | `li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand` |
| 176 | `fmv.d.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `fmv.d.x f13, x20` |
| 177 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 178 | `li` | `boundary_value:int-zero` | `li x19, 0 # SDModel boundary_value: integer boundary operand` |
| 179 | `mulw` | `boundary_value:int-zero` | `mulw x15, x19, x15` |
| 180 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 181 | `fdiv.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fdiv.d f13, f15, f20, dyn` |
| 182 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 183 | `fsgnjx.d` | `boundary_value:fp-qnan` | `fsgnjx.d f16, f18, f14` |
| 184 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 185 | `li` | `boundary_value:int-zero` | `li x17, 0 # SDModel exception_trigger: divide-by-zero operand` |
| 186 | `remu` | `boundary_value:int-zero` | `remu x17, x14, x17` |
| 187 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 188 | `fcvt.s.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fcvt.s.d f17, f15, rne` |
| 189 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 190 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `li x8, 2415919037` |
| 191 | `sh` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `sh x19, 10(x8)` |
| 192 | `li` | `boundary_value:int-zero` | `li x9, 2415919041` |
| 193 | `sw` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `sw x20, 16(x9)` |
| 194 | `li` | neutral | `li x2, 2415919059` |
| 195 | `c.swsp` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | `c.swsp x14, 16(sp)` |
| 196 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand` |
| 197 | `addiw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `addiw x19, x14, 973` |
| 198 | `fle.d` | `boundary_value:fp-qnan` | `fle.d x16, f13, f19` |
| 199 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 200 | `c.addi` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-min` | `c.addi x14, 1` |
| 201 | `li` | `boundary_value:int-zero` | `li x15, 0 # SDModel boundary_value: integer boundary operand` |
| 202 | `mulhu` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `mulhu x16, x15, x20` |
| 203 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand` |
| 204 | `c.andi` | `boundary_value:int-bitmask` | `c.andi x15, -10` |
| 205 | `mulhu` | `boundary_value:int-bitmask` | `mulhu x17, x20, x20` |
| 206 | `c.li` | neutral | `c.li x17, 27` |
| 207 | `divu` | `boundary_value:int-zero` | `divu x16, x14, x18` |
| 208 | `li` | `boundary_value:int-zero` | `li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access` |
| 209 | `lh` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `lh x15, 2(x10)` |
| 210 | `csrrw` | `exception_trigger:csr-access` | `csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup` |
| 211 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup` |
| 212 | `fmv.d.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup` |
| 213 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `li x8, 0 # Pseudo instruction for data-sensitive setup` |
| 214 | `fmv.d.x` | `boundary_value:fp-qnan`<br>`boundary_value:int-zero` | `fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup` |
| 215 | `fmsub.d` | `boundary_value:fp-zero` | `fmsub.d f14, f14, f18, f19, dyn # Post data-sensitive cleanup` |
| 216 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 217 | `c.subw` | neutral | `c.subw x15, x13` |
| 218 | `li` | neutral | `li x11, 2415919065` |
| 219 | `c.ld` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `c.ld x14, 16(x11)` |
| 220 | `fmsub.d` | `boundary_value:fp-qnan` | `fmsub.d f15, f16, f15, f19, rup` |
| 221 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 222 | `fmv.x.w` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmv.x.w x18, f13` |
| 223 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 224 | `li` | neutral | `li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access` |
| 225 | `c.lwsp` | neutral | `c.lwsp x13, 12(sp)` |
| 226 | `fcvt.lu.d` | `boundary_value:fp-qnan` | `fcvt.lu.d x17, f16, dyn` |
| 227 | `csrrs` | `exception_trigger:csr-access` | `csrrs x19, fflags, x0` |
| 228 | `fminm.s` | `boundary_value:fp-zero` | `fminm.s f19, f14, f13` |
| 229 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 230 | `fmsub.s` | `boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` | `fmsub.s f14, f18, f18, f20, dyn` |
| 231 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 232 | `li` | `boundary_value:int-zero` | `li x8, 2143289344 # Pseudo instruction for data-sensitive setup` |
| 233 | `fmv.w.x` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup` |
| 234 | `li` | neutral | `li x8, 522611435 # Pseudo instruction for data-sensitive setup` |
| 235 | `fmv.w.x` | `boundary_value:fp-qnan` | `fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup` |
| 236 | `fmin.s` | `boundary_value:fp-qnan` | `fmin.s f13, f13, f16 # Post data-sensitive cleanup` |
| 237 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 238 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `li x18, -9223372036854775808` |
| 239 | `li` | `boundary_value:int-minus-one` | `li x17, -1 # SDModel boundary_value: signed division overflow corner` |
| 240 | `div` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min`<br>`exception_trigger:signed-div-overflow` | `div x16, x18, x17` |
| 241 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 242 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 243 | `divw` | `boundary_value:int-bitmask` | `divw x14, x14, x20` |
| 244 | `csrrsi` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `csrrsi x19, mtval2, 18` |
| 245 | `addiw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `addiw x18, x15, 15` |
| 246 | `fnmsub.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `fnmsub.s f15, f16, f17, f17, dyn` |
| 247 | `csrrs` | `exception_trigger:csr-access` | `csrrs x13, fflags, x0` |
| 248 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `li x15, -9223372036854775808` |
| 249 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `li x20, -1 # SDModel boundary_value: signed division overflow corner` |
| 250 | `div` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min`<br>`exception_trigger:signed-div-overflow` | `div x18, x15, x20` |
| 251 | `fmul.d` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `fmul.d f17, f15, f20, dyn` |
| 252 | `csrrs` | `exception_trigger:csr-access` | `csrrs x16, fflags, x0` |
| 253 | `li` | neutral | `li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access` |
| 254 | `lwu` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `lwu x18, 3(x11)` |
| 255 | `fcvt.wu.d` | `boundary_value:fp-subnormal` | `fcvt.wu.d x16, f20, rtz` |
| 256 | `csrrs` | `exception_trigger:csr-access` | `csrrs x18, fflags, x0` |
| 257 | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `fence.i` |
| 258 | `addi` | neutral | `addi x18, x13, -1088` |
| 259 | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand` |
| 260 | `sllw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `sllw x16, x17, x15` |
| 261 | `fleq.s` | `boundary_value:fp-zero` | `fleq.s x20, f18, f18` |
| 262 | `csrrs` | `exception_trigger:csr-access` | `csrrs x14, fflags, x0` |
| 263 | `li` | neutral | `li x13, 2147483647 # SDModel boundary_value: integer boundary operand` |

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
| 61 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 62 | `fence.i` | `divu` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-zero` |
| 63 | `divu` | `li` | `boundary_value:int-zero` | neutral |
| 64 | `li` | `fmv.w.x` | neutral | neutral |
| 65 | `fmv.w.x` | `froundnx.s` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` |
| 66 | `froundnx.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 67 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 68 | `fence.i` | `fmax.d` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 69 | `fmax.d` | `csrrs` | neutral | `exception_trigger:csr-access` |
| 70 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 71 | `li` | `subw` | neutral | neutral |
| 72 | `subw` | `li` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 73 | `li` | `c.srai` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 74 | `c.srai` | `c.nop` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | neutral |
| 75 | `c.nop` | `c.ebreak` | neutral | `exception_trigger:cause:0x3`<br>`exception_trigger:system-or-privileged`<br>`exception_trigger:trap` |
| 76 | `c.ebreak` | `li` | `exception_trigger:cause:0x3`<br>`exception_trigger:system-or-privileged`<br>`exception_trigger:trap` | `boundary_value:int-minus-one` |
| 77 | `li` | `c.addi16sp` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask` |
| 78 | `c.addi16sp` | `fmaxm.s` | `boundary_value:int-bitmask` | `boundary_value:fp-snan` |
| 79 | `fmaxm.s` | `csrrs` | `boundary_value:fp-snan` | `exception_trigger:csr-access` |
| 80 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 81 | `li` | `fmv.d.x` | neutral | neutral |
| 82 | `fmv.d.x` | `fclass.d` | neutral | `boundary_value:fp-qnan` |
| 83 | `fclass.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 84 | `csrrs` | `fmadd.s` | `exception_trigger:csr-access` | `boundary_value:fp-zero` |
| 85 | `fmadd.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 86 | `csrrs` | `csrrw` | `exception_trigger:csr-access` | `exception_trigger:csr-access` |
| 87 | `csrrw` | `li` | `exception_trigger:csr-access` | neutral |
| 88 | `li` | `fmv.d.x` | neutral | `boundary_value:fp-qnan` |
| 89 | `fmv.d.x` | `li` | `boundary_value:fp-qnan` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 90 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 91 | `fmv.d.x` | `flt.d` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-subnormal` |
| 92 | `flt.d` | `csrrs` | `boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 93 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 94 | `li` | `sltiu` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 95 | `sltiu` | `csrrw` | `boundary_value:int-zero` | `exception_trigger:csr-access` |
| 96 | `csrrw` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 97 | `li` | `fmv.w.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | neutral |
| 98 | `fmv.w.x` | `li` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 99 | `li` | `fmv.w.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-subnormal`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 100 | `fmv.w.x` | `fsub.s` | `boundary_value:fp-subnormal`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-subnormal` |
| 101 | `fsub.s` | `csrrs` | `boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 102 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 103 | `li` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` |
| 104 | `li` | `remu` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` |
| 105 | `remu` | `fminm.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 106 | `fminm.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 107 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 108 | `li` | `c.sdsp` | neutral | `boundary_value:int-bitmask` |
| 109 | `c.sdsp` | `fmadd.d` | `boundary_value:int-bitmask` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 110 | `fmadd.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 111 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 112 | `li` | `fmv.w.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-zero` |
| 113 | `fmv.w.x` | `fcvt.lu.s` | `boundary_value:fp-zero` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 114 | `fcvt.lu.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-one` | `exception_trigger:csr-access` |
| 115 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 116 | `li` | `csrrc` | `boundary_value:int-zero` | `exception_trigger:csr-access` |
| 117 | `csrrc` | `li` | `exception_trigger:csr-access` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` |
| 118 | `li` | `sltu` | `boundary_value:int-minus-one`<br>`boundary_value:int-zero` | `boundary_value:int-minus-one` |
| 119 | `sltu` | `fence.i` | `boundary_value:int-minus-one` | `exception_trigger:ordering-cache-or-privileged` |
| 120 | `fence.i` | `li` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` |
| 121 | `li` | `mul` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` |
| 122 | `mul` | `fclass.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `boundary_value:fp-qnan` |
| 123 | `fclass.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 124 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 125 | `li` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` |
| 126 | `li` | `divu` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` |
| 127 | `divu` | `csrrw` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `exception_trigger:csr-access` |
| 128 | `csrrw` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask` |
| 129 | `li` | `fmv.w.x` | `boundary_value:int-bitmask` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` |
| 130 | `fmv.w.x` | `li` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 131 | `li` | `fmv.w.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero`<br>`boundary_value:int-zero` |
| 132 | `fmv.w.x` | `fsgnjx.s` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero`<br>`boundary_value:int-zero` | `boundary_value:fp-zero` |
| 133 | `fsgnjx.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 134 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 135 | `fence.i` | `add` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` |
| 136 | `add` | `fmul.s` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min` | `boundary_value:fp-zero` |
| 137 | `fmul.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 138 | `csrrs` | `fnmadd.s` | `exception_trigger:csr-access` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` |
| 139 | `fnmadd.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 140 | `csrrs` | `fmin.s` | `exception_trigger:csr-access` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 141 | `fmin.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 142 | `csrrs` | `csrrw` | `exception_trigger:csr-access` | `exception_trigger:csr-access` |
| 143 | `csrrw` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 144 | `li` | `fmv.d.x` | `boundary_value:int-zero` | `boundary_value:fp-qnan` |
| 145 | `fmv.d.x` | `li` | `boundary_value:fp-qnan` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 146 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 147 | `fmv.d.x` | `fmin.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 148 | `fmin.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 149 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 150 | `li` | `srli` | neutral | neutral |
| 151 | `srli` | `fadd.d` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 152 | `fadd.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 153 | `csrrs` | `addiw` | `exception_trigger:csr-access` | neutral |
| 154 | `addiw` | `csrrci` | neutral | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` |
| 155 | `csrrci` | `c.li` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | neutral |
| 156 | `c.li` | `fmadd.d` | neutral | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 157 | `fmadd.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 158 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 159 | `li` | `fld` | neutral | `boundary_value:fp-subnormal`<br>`boundary_value:int-zero`<br>`boundary_value:memory-edge` |
| 160 | `fld` | `csrrs` | `boundary_value:fp-subnormal`<br>`boundary_value:int-zero`<br>`boundary_value:memory-edge` | `exception_trigger:csr-access` |
| 161 | `csrrs` | `ori` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` |
| 162 | `ori` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-max` | `boundary_value:int-minus-one` |
| 163 | `li` | `mulhu` | `boundary_value:int-minus-one` | `boundary_value:int-minus-one` |
| 164 | `mulhu` | `fmv.x.w` | `boundary_value:int-minus-one` | `boundary_value:fp-qnan` |
| 165 | `fmv.x.w` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 166 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 167 | `li` | `csrrs` | neutral | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` |
| 168 | `csrrs` | `li` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | neutral |
| 169 | `li` | `c.lwsp` | neutral | `boundary_value:int-bitmask` |
| 170 | `c.lwsp` | `fcvt.s.l` | `boundary_value:int-bitmask` | `boundary_value:fp-qnan` |
| 171 | `fcvt.s.l` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 172 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 173 | `li` | `c.lwsp` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` |
| 174 | `c.lwsp` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `boundary_value:int-bitmask` |
| 175 | `li` | `fmv.d.x` | `boundary_value:int-bitmask` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` |
| 176 | `fmv.d.x` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask` | `exception_trigger:csr-access` |
| 177 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 178 | `li` | `mulw` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 179 | `mulw` | `fence.i` | `boundary_value:int-zero` | `exception_trigger:ordering-cache-or-privileged` |
| 180 | `fence.i` | `fdiv.d` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 181 | `fdiv.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 182 | `csrrs` | `fsgnjx.d` | `exception_trigger:csr-access` | `boundary_value:fp-qnan` |
| 183 | `fsgnjx.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 184 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 185 | `li` | `remu` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 186 | `remu` | `fence.i` | `boundary_value:int-zero` | `exception_trigger:ordering-cache-or-privileged` |
| 187 | `fence.i` | `fcvt.s.d` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 188 | `fcvt.s.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 189 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` |
| 190 | `li` | `sh` | `boundary_value:int-bitmask`<br>`boundary_value:int-one` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 191 | `sh` | `li` | `boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `boundary_value:int-zero` |
| 192 | `li` | `sw` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 193 | `sw` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | neutral |
| 194 | `li` | `c.swsp` | neutral | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` |
| 195 | `c.swsp` | `li` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x6`<br>`exception_trigger:trap` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 196 | `li` | `addiw` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` |
| 197 | `addiw` | `fle.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `boundary_value:fp-qnan` |
| 198 | `fle.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 199 | `csrrs` | `c.addi` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-min` |
| 200 | `c.addi` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-one`<br>`boundary_value:int-signed-min` | `boundary_value:int-zero` |
| 201 | `li` | `mulhu` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 202 | `mulhu` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` |
| 203 | `li` | `c.andi` | `boundary_value:int-bitmask`<br>`boundary_value:int-zero` | `boundary_value:int-bitmask` |
| 204 | `c.andi` | `mulhu` | `boundary_value:int-bitmask` | `boundary_value:int-bitmask` |
| 205 | `mulhu` | `c.li` | `boundary_value:int-bitmask` | neutral |
| 206 | `c.li` | `divu` | neutral | `boundary_value:int-zero` |
| 207 | `divu` | `li` | `boundary_value:int-zero` | `boundary_value:int-zero` |
| 208 | `li` | `lh` | `boundary_value:int-zero` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 209 | `lh` | `csrrw` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `exception_trigger:csr-access` |
| 210 | `csrrw` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 211 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 212 | `fmv.d.x` | `li` | `boundary_value:fp-qnan`<br>`boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` |
| 213 | `li` | `fmv.d.x` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `boundary_value:fp-qnan`<br>`boundary_value:int-zero` |
| 214 | `fmv.d.x` | `fmsub.d` | `boundary_value:fp-qnan`<br>`boundary_value:int-zero` | `boundary_value:fp-zero` |
| 215 | `fmsub.d` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 216 | `csrrs` | `c.subw` | `exception_trigger:csr-access` | neutral |
| 217 | `c.subw` | `li` | neutral | neutral |
| 218 | `li` | `c.ld` | neutral | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` |
| 219 | `c.ld` | `fmsub.d` | `boundary_value:int-bitmask`<br>`exception_trigger:cause:0x4`<br>`exception_trigger:misaligned-memory`<br>`exception_trigger:trap` | `boundary_value:fp-qnan` |
| 220 | `fmsub.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 221 | `csrrs` | `fmv.x.w` | `exception_trigger:csr-access` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 222 | `fmv.x.w` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 223 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 224 | `li` | `c.lwsp` | neutral | neutral |
| 225 | `c.lwsp` | `fcvt.lu.d` | neutral | `boundary_value:fp-qnan` |
| 226 | `fcvt.lu.d` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 227 | `csrrs` | `fminm.s` | `exception_trigger:csr-access` | `boundary_value:fp-zero` |
| 228 | `fminm.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 229 | `csrrs` | `fmsub.s` | `exception_trigger:csr-access` | `boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` |
| 230 | `fmsub.s` | `csrrs` | `boundary_value:fp-subnormal`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 231 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-zero` |
| 232 | `li` | `fmv.w.x` | `boundary_value:int-zero` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 233 | `fmv.w.x` | `li` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | neutral |
| 234 | `li` | `fmv.w.x` | neutral | `boundary_value:fp-qnan` |
| 235 | `fmv.w.x` | `fmin.s` | `boundary_value:fp-qnan` | `boundary_value:fp-qnan` |
| 236 | `fmin.s` | `csrrs` | `boundary_value:fp-qnan` | `exception_trigger:csr-access` |
| 237 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 238 | `li` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-minus-one` |
| 239 | `li` | `div` | `boundary_value:int-minus-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min`<br>`exception_trigger:signed-div-overflow` |
| 240 | `div` | `fence.i` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min`<br>`exception_trigger:signed-div-overflow` | `exception_trigger:ordering-cache-or-privileged` |
| 241 | `fence.i` | `fence.i` | `exception_trigger:ordering-cache-or-privileged` | `exception_trigger:ordering-cache-or-privileged` |
| 242 | `fence.i` | `divw` | `exception_trigger:ordering-cache-or-privileged` | `boundary_value:int-bitmask` |
| 243 | `divw` | `csrrsi` | `boundary_value:int-bitmask` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` |
| 244 | `csrrsi` | `addiw` | `exception_trigger:cause:0x2`<br>`exception_trigger:csr-access`<br>`exception_trigger:illegal-or-csr`<br>`exception_trigger:trap` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 245 | `addiw` | `fnmsub.s` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` |
| 246 | `fnmsub.s` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 247 | `csrrs` | `li` | `exception_trigger:csr-access` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 248 | `li` | `li` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` |
| 249 | `li` | `div` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min`<br>`exception_trigger:signed-div-overflow` |
| 250 | `div` | `fmul.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one`<br>`boundary_value:int-signed-min`<br>`exception_trigger:signed-div-overflow` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` |
| 251 | `fmul.d` | `csrrs` | `boundary_value:fp-qnan`<br>`boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 252 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
| 253 | `li` | `lwu` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` |
| 254 | `lwu` | `fcvt.wu.d` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min` | `boundary_value:fp-subnormal` |
| 255 | `fcvt.wu.d` | `csrrs` | `boundary_value:fp-subnormal` | `exception_trigger:csr-access` |
| 256 | `csrrs` | `fence.i` | `exception_trigger:csr-access` | `exception_trigger:ordering-cache-or-privileged` |
| 257 | `fence.i` | `addi` | `exception_trigger:ordering-cache-or-privileged` | neutral |
| 258 | `addi` | `li` | neutral | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` |
| 259 | `li` | `sllw` | `boundary_value:int-bitmask`<br>`boundary_value:int-minus-one` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` |
| 260 | `sllw` | `fleq.s` | `boundary_value:int-bitmask`<br>`boundary_value:int-signed-min`<br>`boundary_value:int-zero` | `boundary_value:fp-zero` |
| 261 | `fleq.s` | `csrrs` | `boundary_value:fp-zero` | `exception_trigger:csr-access` |
| 262 | `csrrs` | `li` | `exception_trigger:csr-access` | neutral |
