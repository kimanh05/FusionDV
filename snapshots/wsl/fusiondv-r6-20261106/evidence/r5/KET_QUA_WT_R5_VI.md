# Kết quả WT R5

Hai nhánh chạy từ 1.664 observed / 1.621 validated / 2.020 applicable. Qwen chạy qua Ollama Windows. Claude chỉ chạy mock.

| Nhánh | Vòng | Backend | Gate | Δ observed | Δ validated | Giây | Token vào/ra |
|---|---:|---|---|---:|---:|---:|---|
| windows-ollama | 1 | EXPLORE_SEQUENCE_CASCADE | PASS_SCOPED | 0 | 0 | 68.682 | 1081/52 |
| windows-ollama | 2 | EXPLORE_M_GENERATOR | PASS_SCOPED | 0 | 0 | 42.384 | 1120/52 |
| windows-ollama | 3 | EXPLORE_SEQUENCE_CASCADE | PASS_SCOPED | 0 | 0 | 48.496 | 1149/47 |
| windows-ollama | 4 | EXPLORE_M_GENERATOR | PASS_SCOPED | 0 | 0 | 43.123 | 1184/49 |
| deterministic | 1 | EXPLORE_SEQUENCE_CASCADE | PASS_SCOPED | 0 | 0 | 14.471 | -/- |
| deterministic | 2 | EXPLORE_M_GENERATOR | PASS_SCOPED | 0 | 0 | 4.873 | -/- |
| deterministic | 3 | EXPLORE_SEQUENCE_CASCADE | PASS_SCOPED | 0 | 0 | 10.148 | -/- |
| deterministic | 4 | EXPLORE_M_GENERATOR | PASS_SCOPED | 0 | 0 | 6.452 | -/- |

- windows-ollama kết thúc tại 1664 observed / 1621 validated / 2020 applicable.
- deterministic kết thúc tại 1664 observed / 1621 validated / 2020 applicable.

So sánh là hai lần chạy từ cùng checkpoint với cùng ngân sách. Một lần chạy mỗi nhánh chỉ cho thấy kết quả trên kịch bản này.
