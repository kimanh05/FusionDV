# Tóm tắt trao đổi với mentor — FusionDV/CVA6, 01/11/2026

Observed coverage hiện tại:1514/2275=66,55%. Directed Assembly được kiểm dual self-check và ordered trace trong phạm vi PC/opcode/privilege/GPR/FPR. Đây chưa phải full signoff; denominator giữ nguyên, RTL không sửa.

Lượt CLINT/WFI mới có4 bài PASS, thêm19 bin; nhóm coverage WFI11/11. Không có mismatch mới trong4 bài này.

Ưu tiên review:

1. **Locked TOR lower bound** — FL-054/COV-061/TP-030. Reproducer pmp_tor_lower_bound_confirm kiểm entry6 thực sự L=1/TOR và upper bound đúng, rồi thử đổi pmpaddr5 khi entry5 OFF. Spike giữ0x20000030; RTL trả0x20000038 (dịch32 byte). Spike PASS, RTL FAIL. Nghi vấn guard core/csr_regfile.sv:1642 kiểm addr_mode của entry hiện tại thay vì entry phía trên. Xin review và xác nhận hướng sửa.
2. **FP signed minimum flags** — FCVT.W.D(-2^31), input biểu diễn chính xác. Numeric result đúng nhưng RTL fflags=NV(0x10), Spike0. Reproducer fp_exact_boundaries dừng ở case đầu. Nghi vấn overflow threshold trong vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv:443 và special-status:702; cần review, chưa kết luận root cause bằng waveform.
3. **ISA support/revision** — ZEXT.H và C.ZEXT.H được Spike extended-ISA chấp nhận nhưng active DUT trap Illegal Instruction. Các Zicond và11 opcode Zcb còn lại đã được tách và PASS. Xin xác nhận supported opcode list/build revision.

Các blocker khác cần phân loại đúng:

- RTL tự kiểm PASS nhưng Spike chưa khớp storage HPM3..8, inhibit và custom cache CSR/FTRAN. Không coi các trường hợp đó là RTL bug; cần reference capability/config tương ứng.
- FENCE.I chạy đúng code mới theo hai trace độc lập, nhưng native visibility bin vẫn MISS: cần review sampler/collector, không sửa test expected hoặc tự ghi HIT.
-9 known issue người dùng/mentor cung cấp vẫn được giữ nguyên, không waiver và không xóa bin.

File ISSUES_VI.md/register.json có19 mục tách loại, exact evidence paths, exit status, ELF hashes và source locations. Các lượt mismatch không được đưa vào union. Còn79 bin mới để đạt ít nhất70%; các mục đang bị chặn cần review thay vì quy mọi FAIL cho test author hoặc mặc định là core lỗi.
