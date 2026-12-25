# FusionDV R3 · CVA6 WT

## Phạm vi và nguồn coverage

| Mốc | Native | Áp dụng | Observed | Validated |
| --- | ---: | ---: | ---: | ---: |
| WT stage F | 2.219 | 2.020 | 1.664 | 1.612 |
| Sau campaign R2 | 2.219 | 2.020 | 1.664 | 1.619 |

Tái dựng R2 từ checkpoint stage F và 10 hồ sơ round có SHA của danh sách native hit. Bảy credit R2 đều đã observed. Policy vẫn giữ 193 N/A và 6 ignore. E0, C70 và WT có checkpoint riêng. E0 dùng trong audit để truy nguồn theo native key nguyên vẹn, gồm metadata và bin ID. E0 không tham gia merge vào WT.

| Nhóm chính của 401 bin còn thiếu | Số bin |
| --- | ---: |
| Data-sensitive | 83 |
| Sequence-sensitive thuần | 0 |
| State-sensitive | 64 |
| Hybrid | 183 |
| Ngoài phạm vi triển khai hiện tại, giữ trong mẫu số | 71 |

Cột `sensitivity` là phân loại chính theo điều kiện lấy mẫu. Chẳng hạn `cp_ftran_pattern` kết hợp CSR hợp lệ với pattern dữ liệu, còn `c_ebreak` phụ thuộc trap/debug và raw instruction. Nhóm ngoài phạm vi gồm 68 bin FENCE.T và 3 bin cache CSR của WT. Có 45 bin đã observed và thiếu oracle/credit. Cột `disposition` ghi thêm nguyên nhân độc lập với sensitivity. Các bin có trạng thái chưa xác định vẫn cần chứng cứ.

- `evidence/r3/audit-final/missing_validated.tsv` có 401 native ID, group, sampler, dòng khai báo, SHA key, trạng thái, đường thực thi khả dụng và lịch sử directed có target cụ thể. Audit gắn lại 255 mục từ bảng prior audit. Trong số đó, 236 khớp SHA sampler. 19 mục còn lại giữ dẫn chứng lịch sử riêng và không kế thừa kết luận từ source khác phiên bản.
- `data_family_provenance.tsv` có 444 bin thuộc các họ opcode/operand đã rà, gồm bin đã validated và bin thiếu. `directed_exact_credit.tsv` liên kết credit với tên test, manifest, ELF SHA, raw coverage SHA và count cùng native key.
- Prefix DATA của R2 bắt được 47 bin, cả 47 đều đã validated. Trong đó 42 đã observed với đúng native key trong E0. Các manifest hậu E0 đã rà không chứng minh credit directed cho 47 bin này. Năm bin còn lại có provenance chưa đầy đủ. Trong phạm vi 444 bin, 12 credit directed có bằng chứng exact, gồm 4 compressed và 8 FP conversion.
- Còn 83 bin data-sensitive, gồm 30 compressed, 2 ZEXT.H và 51 FP conversion. 32/49 FP boundary cross thiếu bị chặn bởi chính `bnd_mask`, gồm opcode rơi vào default và lớp out-of-range của integer-to-FP. 17 cross còn lại được ánh xạ vào profile DATA thử nghiệm. Hai opcode cross-format đi qua Cascade. Tổng cộng 19 ID có ít nhất một đường thử ở R3. 382 ID chưa được ánh xạ, gồm PMP TOR/LR chỉ dùng chẩn đoán.
- `cg_memory_map`, `cg_interrupt`, `cg_sv39`, CSR/trap và các nhóm atomic cần hợp đồng kích thích riêng theo sampler/harness. Các ID chưa có mapping được lưu trong bảng, giữ nguyên denominator.

## BMC và replay

```mermaid
flowchart LR
    A[Native WT hole] --> B{Sampler và backend}
    B --> C[DATA hoặc Cascade sinh ELF]
    B --> D[RTL module ghim SHA và solver]
    D --> E[Witness và ELF self-check]
    C --> F[CVA6 WT và Spike]
    E --> F
    F --> G{Gate và exact native hit}
    G --> H[Coverage feedback cho vòng sau]
```

| Target | Formal và đối chứng | Replay WT |
| --- | --- | --- |
| `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_W_x_min_in_range` | Z3 đạt cover ở step 0 với `fpnew_cast_multi`, RNE, INT32_MIN, kết quả `0xc1e0000000000000`, flags 0. Test sửa VCD result và FPR trace đều bị từ chối. ELF đối chứng sửa kỳ vọng đưa cả hai mô phỏng đến tohost 3. | 16/16 commit, tohost 1/1, native exact hit, PASS_SCOPED, +1 validated trong smoke. |
| `cg_pmp.cp_pmp_permission_scenario.LR_Ronly_allow` | Z3 đạt cover ở step 0 trên `pmp` và `pmp_entry`: locked TOR cho phép đọc và từ chối ghi. | CVA6 trap cause 7 tại LR.D, Spike đọc đúng và tới tohost 1. DEV_060/DEV_071, 0 credit, tắt AUTO. |
| JALR, BEQ và PMP R/W allow | Có hồ sơ R2 riêng. | Kết quả lịch sử ở `evidence/r2`. |

Formal kiểm tra giới hạn trong các mô-đun và miền input của harness. CVA6 replay kiểm chứng ELF cụ thể trên pipeline thực. PMP TOR lower-bound lock, các tổ hợp fault cần testbench hook, CSR/trap, interrupt và MMU tiếp tục cần property và oracle phù hợp.

## DRVFuzz và gate

Pilot với SDModel trên generator tổng quát ghi trap misaligned load/store, illegal instruction và breakpoint, có cả exception ngay trong Spike. Code SDModel có đường cố ý sinh địa chỉ misaligned. Các ca có trap tiếp tục WITHHELD. Profile DATA mới sinh ứng viên bằng DRVFuzz SDModel và giới hạn user instruction vào 16 phép chuyển đổi F/D với signed/unsigned W/L. Profile tổng quát vẫn có trong gói để tái hiện và điều tra. Gate vẫn kiểm completion, tohost, chuỗi commit, deviation và trap như trước.

## Nguồn bài báo gốc

| Công trình | Chiến lược | Số liệu và đơn vị |
| --- | --- | --- |
| DRVFuzz | Dựng SDModel trước vòng fuzzing. Khi fuzz, dùng operand theo predicate và feedback transition ngay trong vòng lặp. Đường coverage tách ra rõ hơn sau khi các baseline chững lại. | Hình 8 đo số branch/toggle RTL. Bảng 4 trên CVA6 ghi 348 unique transition/1.000 lệnh, so với 248 DiveFuzz và 124 Cascade. [USENIX, §§4.1, 6.3](https://www.usenix.org/system/files/usenixsecurity26-yu-zehong.pdf) |
| Cascade | Sinh chương trình ngẫu nhiên có ràng buộc, liên kết data flow và control flow bằng ISA pre-simulation ngay từ đầu. | Trên Rocket cũ, control-register coverage đạt mức của DifuzzRTL khoảng 97× nhanh hơn với sinh live. So sánh simulator coverage với TheHuzz báo 28,2× về tốc độ. Phép đo mux-select của bài loại CVA6 vì lỗi Yosys. [USENIX, §7.4](https://www.usenix.org/system/files/usenixsecurity24-solt.pdf) |
| BMCFuzz | CGF khám phá nhanh và lưu snapshot. BMC xuất phát từ snapshot để tìm điểm chưa hit, rồi trả witness làm seed cho CGF. Chuyển qua lại theo tốc độ tăng coverage. Artifact khởi tạo CGF với corpus và giới hạn 3.000 lượt trước vòng snapshot. [Mã điều phối của tác giả](https://github.com/iscas-versys/BMCFuzz/blob/main/BMCFuzz.py#L161-L240) | Các DUT của bài là NutShell, Rocket và BOOM. Abstract/artifact xác nhận cải thiện coverage so với baseline. Chưa đối chiếu được các điểm cuối định lượng từ bảng của bản IEEE. [ICCAD paper](https://doi.org/10.1109/ICCAD66269.2025.11240887) · [Artifact của tác giả](https://github.com/iscas-versys/BMCFuzz) |

Các metric bài báo dùng RTL coverage hoặc transition theo instrument của từng nhóm. Coverage native WT trong báo cáo này đếm functional bin theo policy cố định 2.020.

## Campaign thực tế và kịch bản Agent

Qwen qua Windows Ollama chạy 8 vòng WT trong 246.5 giây, kể cả thời gian được cộng khi resume. Dừng theo ngân sách vòng. Điểm cuối là **1,664 observed / 1,621 validated / 2.020 áp dụng**. Delta **+0 observed, +2 validated**. Resume tái dựng đúng coverage. Bản sao sửa trace bị từ chối.

| Vòng | Backend | Gate | Commit CVA6/Spike | Δ obs/val | Giây | Token vào/ra | Lý do Agent |
| ---: | --- | --- | --- | --- | ---: | --- | --- |
| 1 | STATE | PASS_SCOPED | 16/16 | 0/1 | 63.10 | 552/55 | It has the fewest missing bins and no unobserved holes, indicating minimal coverage gap. |
| 2 | DATA | PASS_SCOPED | 278/278 | 0/0 | 21.31 | 496/41 | It has the most missing bins and new holes to explore. |
| 3 | Cascade | PASS_SCOPED | 256/256 | 0/0 | 36.05 | 530/52 | It has more unobserved holes and is prioritized for new hole exploration. |
| 4 | DATA | PASS_SCOPED | 260/260 | 0/0 | 22.40 | 564/44 | It has the most missing bins and is data-driven, addressing exact holes directly. |
| 5 | Cascade | PASS_SCOPED | 339/339 | 0/0 | 25.25 | 497/44 | It has unobserved holes and recent pass outcome, indicating potential for new coverage. |
| 6 | DATA | PASS_SCOPED | 258/258 | 0/0 | 25.22 | 564/59 | It has missing bins and unobserved holes, indicating coverage gaps that can be addressed with data-driven exploration. |
| 7 | Cascade | PASS_SCOPED | 216/216 | 0/0 | 29.49 | 564/56 | It has more unobserved holes and is part of a sequence strategy that explores generated programs. |
| 8 | DATA | PASS_SCOPED | 261/261 | 0/1 | 23.66 | 564/47 | It has missing bins and unobserved holes, indicating coverage gaps that DATA strategy can address. |

Native ID được cộng validated trong campaign
- Vòng 1 · `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_W_x_min_in_range`
- Vòng 8 · `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_WU_D_x_min_in_range`

Ở checkpoint thật đầu vòng 1, cả ba backend được đưa vào schema. Hai lượt liên tiếp không tăng coverage của một backend có thể tạm gác backend đó nếu còn lựa chọn khả dụng. Log `selector_context.json` và `escalation.json` ghi rõ tập cho phép và lần áp dụng điều kiện.

Ở smoke DATA cô lập từ stage F, CVA6/Spike khớp 251/251 commit, gate PASS_SCOPED, +3 validated trên baseline 1.612. Kết quả smoke đứng riêng vì baseline khác.

Trong kịch bản matched giữ lại `cg_pmp.cp_pmp_permission_scenario.W_allow_store`, Qwen chọn STATE → DATA → STATE khi lần lượt dùng 0, 2, rồi 4 kết quả pilot không tăng coverage. Ca cuối replay 17/17 commit và native hit. Khi còn hai backend hợp lệ, Qwen chọn DATA. Khi cả hai backend khám phá bị tạm gác, schema chỉ còn STATE. Dữ liệu held-out và ELF kết quả nằm riêng ngoài campaign.

Replay PMP TOR/LR độc lập cho tohost 3/1 và raw sampler count 1. Raw hit thuộc chế độ scenario, đi cùng DEV_060/DEV_071 và có 0 validated credit.

Regression 44/44. Đối chứng ELF sửa kết quả mong đợi đi đến tohost 3 trên cả CVA6 và Spike. Pilot tổng quát 8 vòng và campaign profile mới 8 vòng có log riêng. Các ELF khác nhau giữa hai lượt, vì vậy so sánh này ghi nhận kết quả gate và coverage của từng lượt.
