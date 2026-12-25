from pathlib import Path
import json,shutil
local=Path(__file__).parent
f=local/'validation_compact_v116.json'
r=json.loads(f.read_text())
r['legacy_memory_tests']={'passed':1,'failed':1,'failure':'test_real_collection hardcodes len(planner_decisions)==3; actual 4. Legacy file left unchanged.'}
f.write_text(json.dumps(r,ensure_ascii=False,indent=2))
root=Path('/home/kiman/fusiondv-cva6-integration-v110')
doc=root/'tools/README_cva6_orchestrator_v116.md'
with doc.open('a') as out:
    out.write('''\n## Kết quả kiểm tra ngày 24/10/2026\n\nSyntax PASS; 43 tests v114-v116 PASS; dry-run toàn luồng PASS. Ba kiểm tra CLI thực tế: resume mock plan-only không gọi model và không tạo generator PASS; sai round bị từ chối PASS; plan live cũ bị chặn bởi provenance sau sửa PASS.\n\nĐã gọi Qwen live đúng MỘT lần: transport thành công sau 44.26 giây, prompt 3090 byte/827 token, output 64 token. Phản hồi chọn đúng action DATA nhưng first_check chỉ là round1h. Review từ chối vì đó là round đã chạy và không yêu cầu generation mới. Result ban đầu được giữ trong result_before_semantic_review.json; result.json cập nhật PLAN_REJECTED_ON_REVIEW, kèm semantic_review.json. Không có plan live hợp lệ để execute.\n\nSau review, validator yêu cầu generation/testcase/ELF, kiểm round trong first_check, prompt truyền requested_round và yêu cầu câu hành động cụ thể. Bản cuối được kiểm offline/dry-run, CHƯA gọi live lần hai. Không sử dụng plan trong output 20261024T101933Z-203f217123 hoặc 20261024T102103Z-c29c850b51.\n\nTest memory legacy riêng: 1 PASS, 1 FAIL tại test_real_collection do cố định số planner_decisions=3 nhưng dữ liệu hiện có 4. Giữ nguyên collector và test v1; không sửa lịch sử để làm test pass.\n\nBước tiếp theo vẫn là lệnh --plan-only ở đầu tài liệu; chỉ khi PLAN_ONLY_PASS sau validator cuối mới dùng plan được in ra cho một round thật theo lựa chọn của người dùng.\n''')
shutil.copy2(doc,local/doc.name)
print('Saved validation report and updated README.')
