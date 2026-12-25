# Covergroup và từng bin chưa hit — 2026-11-01

Snapshot: stage8, observed 1516/2275 (66,64%); còn 759 bin. Đây không phải accepted/full architectural signoff.

Bảng gồm đủ mọi covergroup trong universe 2275. Các nhóm 0 MISS không có dòng bin còn thiếu; không có nghĩa đã full feature signoff. Lượt này chỉ đọc/audit và lập hồ sơ, không chạy test hoặc thay RTL/sampler.

Trạng thái “chưa kết luận” khác “test đã FAIL”. Chỉ các mismatch có evidence mới được ghi đã tái hiện. Known issue do người dùng cung cấp giữ nhãn riêng. Không waiver hay thay denominator.

## Tổng hợp covergroup

| Covergroup | Hit / tổng | Chưa hit |
|---|---:|---:|
| cg_atomic | 41/65 | 24 |
| cg_atomic_permission | 21/24 | 3 |
| cg_compressed | 116/182 | 66 |
| cg_core_config | 6/6 | 0 |
| cg_csr | 88/130 | 42 |
| cg_d_ext_arith | 25/25 | 0 |
| cg_d_ext_conv | 47/71 | 24 |
| cg_d_ext_fma | 10/10 | 0 |
| cg_d_ext_mem | 10/10 | 0 |
| cg_d_ext_misc | 16/16 | 0 |
| cg_debug | 11/40 | 29 |
| cg_exception | 25/47 | 22 |
| cg_extra_isa | 70/72 | 2 |
| cg_f_ext_arith | 25/25 | 0 |
| cg_f_ext_conv | 43/61 | 18 |
| cg_f_ext_fma | 10/10 | 0 |
| cg_f_ext_mem | 11/11 | 0 |
| cg_f_ext_misc | 16/16 | 0 |
| cg_fence | 12/14 | 2 |
| cg_fence_t | 1/69 | 68 |
| cg_fp_ctrl | 23/33 | 10 |
| cg_interrupt | 36/73 | 37 |
| cg_m_ext | 47/55 | 8 |
| cg_memory_map | 14/189 | 175 |
| cg_pa_width | 5/5 | 0 |
| cg_perf | 110/259 | 149 |
| cg_pmp | 44/73 | 29 |
| cg_privilege | 12/19 | 7 |
| cg_reset_boot | 4/4 | 0 |
| cg_rv64_width | 14/14 | 0 |
| cg_rv64i_alu | 158/168 | 10 |
| cg_rv64i_ctrl | 47/47 | 0 |
| cg_rv64i_mem | 43/43 | 0 |
| cg_superscalar | 9/10 | 1 |
| cg_sv39 | 108/109 | 1 |
| cg_trap_context | 215/220 | 5 |
| cg_trap_vector | 12/39 | 27 |
| cg_wfi | 11/11 | 0 |

## Cách đọc hồ sơ

Mỗi bin có trạng thái, nguyên nhân, bước xử lý, known issue liên quan và đường dẫn sampler. Các đường dẫn sampler là vị trí khai báo coverpoint/cross, không tự chứng minh root cause RTL.

## Hồ sơ từng nhóm

- [cg_atomic: 24 bin](groups/cg_atomic.md)
- [cg_atomic_permission: 3 bin](groups/cg_atomic_permission.md)
- [cg_compressed: 66 bin](groups/cg_compressed.md)
- [cg_csr: 42 bin](groups/cg_csr.md)
- [cg_d_ext_conv: 24 bin](groups/cg_d_ext_conv.md)
- [cg_debug: 29 bin](groups/cg_debug.md)
- [cg_exception: 22 bin](groups/cg_exception.md)
- [cg_extra_isa: 2 bin](groups/cg_extra_isa.md)
- [cg_f_ext_conv: 18 bin](groups/cg_f_ext_conv.md)
- [cg_fence: 2 bin](groups/cg_fence.md)
- [cg_fence_t: 68 bin](groups/cg_fence_t.md)
- [cg_fp_ctrl: 10 bin](groups/cg_fp_ctrl.md)
- [cg_interrupt: 37 bin](groups/cg_interrupt.md)
- [cg_m_ext: 8 bin](groups/cg_m_ext.md)
- [cg_memory_map: 175 bin](groups/cg_memory_map.md)
- [cg_perf: 149 bin](groups/cg_perf.md)
- [cg_pmp: 29 bin](groups/cg_pmp.md)
- [cg_privilege: 7 bin](groups/cg_privilege.md)
- [cg_rv64i_alu: 10 bin](groups/cg_rv64i_alu.md)
- [cg_superscalar: 1 bin](groups/cg_superscalar.md)
- [cg_sv39: 1 bin](groups/cg_sv39.md)
- [cg_trap_context: 5 bin](groups/cg_trap_context.md)
- [cg_trap_vector: 27 bin](groups/cg_trap_vector.md)