# E0 coverage accounting — 04/11/2026

Đã sửa trực tiếp trong WSL. E0 được người dùng xác nhận: `E0_arch_atomic_replay_v1/e0_observed_plus_validated_arch.dat`.
SHA-256: `0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836`.
Không lấy Oct23 round1g hoặc báo cáo Nov2 làm baseline.

## Xác minh E0

Dựng lại từ đúng 39 native coverage files có SHA trong `e0_baseline_manifest.json`, cộng 201 arch tests INCLUDED trong inventory 205 mục. Kết quả khớp mọi hit count của E0, không chỉ số HIT. 4 lỗi lịch sử vẫn giữ: 2 VALIDATION_FAILED, 1 INFRA_ERROR, 1 BUILD_ERROR.
Bản simulator lịch sử khớp hash trong manifest. Bằng chứng E0 gốc không bị ghi đè.

| Cách tính E0 gốc | HIT / TOTAL | Tỷ lệ |
|---|---:|---:|
| Raw | 856 / 2275 | 37.63% |
| Native applicable (6 ignore) | 856 / 2269 | 37.73% |
| Candidate thêm 3 Atomic × BootROM | 856 / 2266 | 37.78% |

6 bin ignore được lưu đầy đủ trong `frozen_e0.json`, kể cả hai checker-failure bins MPRV/trap target. Ignore khỏi mẫu số không waive known bug; raw hits và metadata vẫn còn. 12 cross aq/rl ngoài RAM chỉ là candidates chờ scope review, vẫn enabled. Không tự loại 92 known issues hoặc 301 MODEL_OR_NA.

## File đã sửa/thêm

- CVA6 `tests/round1e/cva6_verilator_bridge.py`: parser metadata theo delimiter, giữ giao diện mapping count cũ; enabled theo native ignore; thêm raw/applicable, SHA dữ liệu, native model/scope fingerprint, guard merge/comparison; exclusion tùy chọn theo exact ID và reason. Schema v1 và cột CSV raw cũ được giữ.
- CVA6 `tests/round1e/test_scope_accounting.py`: 6 tests.
- FusionDV `tools/cva6_scope_accounting_20261104.py`: kiểm chứng E0 theo filelist/checkpoint/hash, candidate audit và replay biệt lập, mặc định chạy tuần tự để hạn chế tài nguyên.
Backup parser trước sửa: `tests/round1e/scope_accounting_backup_20261104/cva6_verilator_bridge.py`. Diff: `bridge.patch`. Không sửa RTL core hoặc các thay đổi coverage SV có sẵn.

## Kiểm thử và chạy thực tế

6/6 unit/integration tests PASS. CLI dùng Coverage Adapter thật PASS: 652 → 856 raw HIT, +204, lost=0, applicable denominator 2269. Model cũ 2275 và scoped 2219 bị guard từ chối merge.
Replay 5 ELF khác nhau từ inventory E0 trên `work-ver-cov-scoped-hpdcfg/Variane_testharness`: 5 hoàn tất và có native coverage, gồm directed LR/SC. Có một lần chạy đồng thời bị kill rc=-9; chạy lại riêng hoàn tất. Không kết luận OOM khi chưa có kernel evidence. Giữ log thất bại.
Replay là DUT completion, không lặp lại Spike/signature validation. DEV_074_ECALL_TVAL vẫn xuất hiện trong no-fence test và không được waive. Trạng thái báo cáo UNKNOWN cho ISA validation.

**Chưa chạy đủ 240 đầu vào trên model scoped. Kết quả 5 ELF không phải baseline E0 mới.** E0 gốc 652 component vốn observational; không nâng thành Spike validated.

## Lệnh đã chạy

```bash
cd ~/riscv-tools/cva6-pulp-v1.0.0/tests/round1e
python3 -m unittest -v test_scope_accounting
python3 ~/fusiondv-cva6-integration-v110/tools/cva6_scope_accounting_20261104.py --out ~/fusiondv-cva6-integration-v110/reports/scope_e0_pilot_20261104 --replay --limit 4
python3 ~/fusiondv-cva6-integration-v110/tools/cva6_scope_accounting_20261104.py --out ~/fusiondv-cva6-integration-v110/reports/scope_e0_retry_20261104 --replay --offset 3 --limit 1
python3 ~/fusiondv-cva6-integration-v110/tools/cva6_scope_accounting_20261104.py --out ~/fusiondv-cva6-integration-v110/reports/scope_e0_arch_pilot_20261104 --replay --offset 39 --limit 1
python3 ~/fusiondv-cva6-integration-v110/tools/cva6_scope_accounting_20261104.py --out ~/fusiondv-cva6-integration-v110/reports/scope_e0_final_20261104
```

CLI adapter thật được chạy với before `E0_baseline_652_native.dat`, after E0 đã đóng, `--expected-total 2275 --expected-before 652 --expected-after 856 --test-result UNKNOWN`. Kết quả trong `adapter_integration/`.

Coverage union của 5 ELF scoped: {"raw_total": 2219, "raw_hit": 508, "applicable_total": 2213, "applicable_hit": 508, "excluded_total": 6}.
