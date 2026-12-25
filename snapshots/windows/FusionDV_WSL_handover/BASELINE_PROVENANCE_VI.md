# Audit provenance baseline Round1G

Đọc trực tiếp native .dat và log hiện có. Không tự gắn nhãn riscv-dv-only cho 506 bin.

Baseline: 506/2275, SHA256 `7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba`.

|Native file|HIT|Total|
|---|---:|---:|
|`coverage_pyflow_compressed.dat`|321|2275|
|`coverage_round1g_merged.dat`|506|2275|
|`preexisting_1792741960.dat`|321|2275|

Reconstruction (exact bin IDs):
```json
{
  "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/logs/round1g/preexisting_1792741960.dat": {
    "union_matches_baseline": false,
    "preexisting_only_hits": 0,
    "pyflow_only_hits": 0
  }
}
```

Log generate/compile có đường dẫn riscv-dv/run.py, testlist pyflow_branch_smoke.yaml và assembly được compile. Đây là bằng chứng có thành phần PyFlow; chưa chứng minh nguồn của mọi preexisting bin. E0 vẫn chưa được chạy; cần adapter PyFlow end-to-end độc lập và kiểm chứng artifact trước khi so sánh.

Git HEAD/status và hash source RTL/Rust/TOML hiện tại nằm trong baseline_provenance_audit.json; repo không có git được ghi đúng lỗi, không tạo SHA giả.