# Tích hợp CVA6 STATE v120 — 26/10/2026 (Asia/Saigon)

Đã triển khai và chạy trực tiếp trong `/home/kiman/fusiondv-cva6-integration-v110`.
STATE hiện là **bounded RTL branch-unit proxy**, sinh witness mới bằng Yosys/SMTBMC/Z3 rồi sinh ELF từ toán hạng solver. Chỉ hỗ trợ target `cg_rv64i_ctrl.cp_jalr_preclear_bit0.preclear_bit0_1`; miền tìm base có giới hạn thay đổi theo hash plan, immediate được solver tìm. Đích raw lẻ `0x80000201` và đích replay `0x80000200` được giới hạn để dựng ELF an toàn. Không phải port BMCFuzz full-core; internal FSM/temporal equivalence vẫn `NOT_CHECKED`.

Đã nối vào generators, Qwen compact, orchestrator, campaign, DUT adapter và feedback. Ledger `tools/cva6_pending_coverage_v116.py` tự thu nhận STATE qua manifest generator chuẩn và gọi feedback tái kiểm chứng. `--goal STATE` buộc action/profile/target; vòng tiếp theo của campaign dùng AUTO. AUTO gỡ STATE khỏi các action thực thi khi target duy nhất đã có trong pending union. DATA DRVFuzz và SEQUENCE Cascade giữ profile/pin riêng.

Các chốt: pin profile/tool/RTL/sampler/DUT binary; baseline SHA cố định; plan/goal/round/provenance; solver cover + VCD inputs/outputs; tái dựng model formal và ELF; DUT SUCCESS; RVFI input/target/link; native target HIT; bin universe; khử trùng exact bin ID. Sai hoặc thiếu bằng chứng thì dừng. Không tự chuyển sang `HIT_VERIFIED`, không merge/promote.

| Vòng | Goal | Action đo được | Bin mới so baseline | Bin unique mới so union trước vòng | Candidate union | Trạng thái |
|---|---|---|---:|---:|---:|---|
| 1 | STATE | EXPLORE_STATE_BMC | 3 | 2 | 684 | ROUND_COMPLETED |
| 2 | AUTO | Chặn trước DUT | — | — | — | FAILED |
| AUTO retry | AUTO | EXPLORE_M_GENERATOR | 49 | 6 | 690 | ROUND_COMPLETED |

Vòng AUTO đầu bị cắt phản hồi Qwen ở 160 token (`done_reason=length`), nên dừng trước generator/DUT và không có điểm đo. Đã thử lại đúng một vòng AUTO với `--num-predict 300`; kết quả ở `/home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/campaign_98268a02e6e8/result.json`. Không sử dụng plan giả hay fallback tự chọn action.

Witness STATE cuối: base `0x80000121`, immediate `224`, PC `0x8000000c`, raw `0x80000201`, next retired PC `0x80000200`, link `0x80000010`; native target HIT `1`. Đây là witness sinh mới, không nhập HIT từ v119 thủ công.

Ledger tái kiểm chứng cuối: **690/2275 (30.33%)**, 184 bin ngoài baseline, 15 run đang được tính. Còn 1585 bin chưa quan sát trong union này. **Coverage closure chưa đạt.** Mọi bin tăng là `HIT_CANDIDATE`; architectural validity chưa được độc lập chứng minh.

Official Round1G vẫn **506/2275 (22.24%)**, SHA256 `7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba`. `coverage_merge=NOT_RUN`.

Kiểm thử: 109 regression PASS (có formal/ELF thật, tamper hash, model/ELF bị sửa rồi rehash, thiếu witness, sai goal/profile/target/round, DATA/SEQUENCE và experience memory); thêm 8 ca phá trên bản sao DUT thực đều REJECTED, gồm đổi STATE thành DATA, thiếu/giả RVFI, mất completion và native target MISS dù đã cập nhật hash/count. Quét ledger lặp lại không tăng bin. Chi tiết: `/home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/campaign_8cd8e6ee1610/regression_109.log` và `/home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/campaign_8cd8e6ee1610/state_audit.json`.

Run phát triển trước fix cuối được lưu nguyên byte tại `/home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/state_v120_development_archive` cùng `archive_reason.json`; không dùng trong ledger hiện tại và không sửa hash để hợp thức hóa. Backup trước sửa: `/home/kiman/fusiondv-cva6-integration-v110/backups/state_v120_20261025T171119Z` (`full_manifest.json`). Các lần thử thất bại không được cộng bin.

Artifact chính: `/home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/campaign_8cd8e6ee1610/result.json`, `/home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/campaign_8cd8e6ee1610/final_summary.json`, `/home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/campaign_8cd8e6ee1610/final_pending_coverage.json`, `/home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/campaign_8cd8e6ee1610/source_hashes.json`. Mã STATE: `/home/kiman/fusiondv-cva6-integration-v110/tools/cva6_state_proxy_v120.py`; profile: `/home/kiman/fusiondv-cva6-integration-v110/configs/cva6_state_proxy_v120.json`; harness: `/home/kiman/fusiondv-cva6-integration-v110/src/backends/state/cva6_jalr_proxy_v120.sv.in`. Pin nguồn đã đóng băng: nguồn drift sẽ chặn revalidation; không tự cập nhật pin.

Lệnh đã chạy:

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
python3 tools/cva6_campaign_v117.py --execute --goal STATE --budget 2 --timeout 120 --llm-timeout 180 --round-timeout 900
python3 tools/cva6_campaign_v117.py --execute --goal AUTO --budget 1 --num-predict 300 --timeout 120 --llm-timeout 180 --round-timeout 900
python3 -m unittest discover -s tools -p 'test_*.py'
```

Kiểm chứng lại STATE đã đo:

```bash
python3 tools/cva6_state_proxy_v120.py --verify-dut /home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/round1cascade_campaign_8cd8e6ee1610_1/dut-v116-20261025T172526Z-d8b44632f44d
```

Với ledger hiện tại, dùng `python3 tools/cva6_campaign_v117.py --execute --goal AUTO --budget 2 --num-predict 300 --timeout 120 --llm-timeout 180 --round-timeout 900` để tiếp tục thăm dò DATA/SEQUENCE. Muốn mở rộng STATE cần thêm target, predicate, witness-to-ELF và kiểm chứng DUT riêng; chưa cho phép full-core STATE tùy ý.
