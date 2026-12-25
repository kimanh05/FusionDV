# FusionDV thực tế

| Phần | Kết quả kiểm tra |
| --- | --- |
| DATA | DRVFuzz profile DRVFUZZ_CVA6_RV64_PROVEN |
| SEQUENCE | Cascade profile CASCADE_CVA6_HANDOFF_V117; mã hiện tại đã thay profile PyFlow cũ trong README |
| FORMAL/STATE | CVA6_JALR_PROXY_BMC_V120, proxy branch_unit JALR; không phải full-core BMC |
| Điều phối | cva6_orchestrator_v116.py: collect memory → retrieve candidates → Qwen JSON action_id/reason/first_check → provenance/allowlist → generate → DUT → coverage feedback → memory/ledger → next plan |
| Kinh nghiệm | compact_experience/recent_measured_outcomes/latest_verified_feedback/pending bins; một phần lịch sử được rút gọn, không tự hiểu hết mọi tài liệu |
| Reward/training | Không thấy cập nhật trọng số/optimizer trong đường chạy này. Feedback và lựa chọn vòng sau là cơ chế bên ngoài model; không phải tự động reinforcement learning |
| Baseline | Orchestrator cố định official 506/2275 và round1g report. Chưa bind E0 856 hoặc E1 1240; chưa thể gọi là E2/E3 hợp lệ |
| Windows Ollama | Process ollama.exe và ollama app.exe; /api/tags trả qwen3:4b-instruct, 4B Q4_K_M |
| Port | Windows localhost:11434 là HTTP Ollama. WSL localhost:11434 không kết nối. Code hiện gọi PowerShell Windows bridge để POST /api/chat |
| RTL port | Log Verilator có Listening on port ngẫu nhiên; harness có JTAG remote bitbang; không nhầm với cổng Ollama. Không bật JTAG trong replay |
| Giới hạn | Exact operand/sequence targeting chưa được chứng minh; không đảm bảo hit; E1 directed gain không phải Agent gain |

Agent run logs: agent_smoke.log và agent_smoke_retry.log; xem daily_status.md cho kết quả cuối. Các source được snapshot trong fusiondv_sources/.


Agent final: ROUND_COMPLETED; next plan VALIDATED_ADVISORY_ONLY (chưa execute). Target cg_m_ext.cp_operand_corner.max_signed = MISS. Có 1 event DEV_074_EBREAK_TVAL: EBREAK pc=0x80000522, xtval=0x9002, collector expected PC. REVIEW_REQUIRED; chưa phân loại dứt điểm spec/config/RTL/checker, không merge hay tuyên bố functional pass.
