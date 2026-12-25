#!/usr/bin/env python3
"""Write the Vietnamese R2 handoff from measured campaign summaries."""
import json
import sys
from pathlib import Path

root = Path(sys.argv[1])
runs = root / "runs"


def summary(name):
    return json.loads((runs / name / "summary.json").read_text())


def table(name):
    s = summary(name)
    lines = ["| Vòng | Backend | Gate | Commit CVA6/Spike | Δ obs/val | Vòng (s) | Agent (s) | Token vào/ra |",
             "| ---: | --- | --- | ---: | ---: | ---: | ---: | ---: |"]
    for row in s["rounds"]:
        path = runs / name / f"round1wt_{row['round']}" / "decision_0_metrics.json"
        agent = json.loads(path.read_text()) if path.is_file() else {}
        commits = "/".join(map(str, row.get("commits", ())))
        obs, val = (len(row.get(key, [])) for key in ("observed_delta", "validated_delta"))
        usage = agent.get("usage", {})
        tokens = f"{usage.get('input_tokens', '—')}/{usage.get('output_tokens', '—')}"
        action = row.get("action", "—").replace("EXPLORE_SEQUENCE_CASCADE", "Cascade")
        lines.append(f"| {row['round']} | {action} | {row.get('gate', '—')} | {commits} | "
                     f"{obs}/{val} | {row['seconds']:.1f} | {agent.get('seconds', '—')} | {tokens} |")
    return "\n".join(lines)


base, new = summary("auto-baseline"), summary("auto-r2")
wall, plateau = summary("wall-r2"), summary("plateau-r2")
assert (len(base["rounds"]), base["final"]) == (8, [1664, 1614])
assert (len(new["rounds"]), new["final"]) == (10, [1664, 1619])
assert all(row["selected_by"] == "windows-ollama" and row["gate"] == "PASS_SCOPED"
           for s in (base, new) for row in s["rounds"])
assert wall["stop"] == "WALL_BUDGET"
assert plateau["stop"] == "PLATEAU"
assert (runs / "auto-r2/resume.exit").read_text().strip() == "0"
validated_bins = "\n".join(f"- Vòng {row['round']} · `{bin_id}`" for row in new["rounds"]
                           for bin_id in row["validated_delta"])

report = f"""# FusionDV CVA6 WT R2 · Báo cáo bàn giao

Phạm vi WT cố định ở 2.219 bin native, trừ 193 N/A và 6 ignore, còn 2.020 bin áp dụng.
Hai campaign xuất phát độc lập từ 1.664 observed và 1.612 validated.
E0, blind C70 và Round1G dùng checkpoint riêng. Gói giữ nguyên các file checkpoint ban đầu.

## Campaign AUTO trên CVA6 và Spike

**Bản R2** chạy 10 vòng trong {new['seconds']:.1f} giây. Qwen qua Windows Ollama chọn Cascade
cả 10 vòng, tất cả qua gate. Kết quả 1.664 observed và 1.619 validated, delta +0/+7.
Bảy bin này đã observed trước campaign. Trong checkpoint thật, DATA thiếu lỗ thuộc nhóm nó
hỗ trợ và STATE thiếu lỗ thuộc registry. Cascade vì thế là ứng viên khả dụng duy nhất.
Kết quả hai campaign dùng các ELF khác nhau, nên chênh lệch số bin chưa đo được hiệu quả riêng của chính sách mới.

{table("auto-r2")}

Các bin validated thêm

{validated_bins}

**Bản gốc** chạy 8 vòng trong {base['seconds']:.1f} giây, Cascade qua gate cả 8 vòng.
Kết quả 1.664 observed và 1.614 validated, delta +0/+2.

{table("auto-baseline")}

Kịch bản cô lập giữ lại bin PMP `R_allow_load` khỏi tập validated trong bộ nhớ.
Qwen chọn Cascade trước feedback. Khi nhận hai vòng Cascade 5 và 6 có delta 0,
bộ điều phối tạm gác Cascade và Qwen chọn STATE. Solver, replay CVA6/Spike và
native sampler đều qua, 16/16 commit. Kết quả chỉ xác minh đường đi từ feedback tới
STATE và nằm riêng ở `evidence/r2/escalation-scenario/`.

## BMC và gate

| Smoke cố định goal | Kết quả | Commit CVA6/Spike |
| --- | --- | ---: |
| STATE · PMP R_allow_load | RTL cover đạt, RVFI đúng, native hit, PASS_SCOPED | 16/16 |
| STATE · PMP W_allow_store | RTL cover đạt, RVFI đúng, native hit, PASS_SCOPED | 17/17 |
| STATE · JALR bit 0 bằng 0 | RTL proxy cover đạt, native hit, PASS_SCOPED | 12/12 |
| STATE · BEQ taken | RTL proxy cover đạt, native hit, PASS_SCOPED | 8/8 |
| SEQUENCE · Cascade | PASS_SCOPED | 276/276 |
| DATA · DRVFuzz | WITHHELD, trap xuất hiện trong trace, validated +0 | 645/645 |

Hai property PMP dùng RTL `pmp` và `pmp_entry` pin SHA, locked NAPOT 8 byte trong M-mode.
Chúng kiểm tra tình huống cho phép đọc/ghi cùng đối chứng bỏ quyền trên cùng địa chỉ.
Cả hai bin đã validated từ trước. Phạm vi proof giới hạn trong mô-đun và domain của harness.
Replay cấp CPU xác minh witness cụ thể. Full-core BMC và các mục tiêu PMP TOR,
trap, WFI, interrupt và MMU cần harness và oracle riêng.

DRVFuzz đã sinh ELF và chạy cả hai mô phỏng. Log có misaligned load/store, illegal instruction
và breakpoint. Gate hiện giữ validated credit khi có trap vì chưa đối chiếu được toàn bộ
chuỗi trap. Các bất thường phần cứng đã biết giữ trong sổ lỗi WT.

## Kiểm thử và tái lập

- 43/43 test qua, gồm đối chứng sửa tín hiệu witness và kết quả load trong RVFI.
- Resume campaign 10 vòng kiểm lại SHA artifact, tái dựng đúng union coverage. Resume bản sao có trace sửa bị từ chối.
- WALL_BUDGET dừng mở vòng mới sau {len(wall['rounds'])} vòng. PLATEAU cấu hình 2 dừng sau
  {len(plateau['rounds'])} vòng trong lượt riêng. Đây là kiểm tra điều kiện dừng đã cấu hình.
- Các lượt smoke chọn goal cố định kiểm tra backend và đường replay. Claude API được test bằng mock.
  Cần API key được cấp phép để xác minh Claude live. Xem README để đổi provider.
- C70 có lệnh benchmark và checkpoint. Cần corpus conventional độc lập đã freeze để đo so sánh.
  Quy trình dựng lại simulator byte-identical từ source vẫn cần kiểm chứng.

Gói gồm mã FusionDV, snapshot CVA6 và submodule, overlay WT, simulator và Spike pin SHA,
các backend, README WSL, báo cáo HTML lịch sử và log từng vòng ở `evidence/r2/`.
"""
(runs / "BAO_CAO_BAN_GIAO_VI.md").write_text(report, encoding="utf-8")
