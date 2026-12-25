Anh ơi, em đã kiểm riêng các nhóm thiếu PASS evidence bằng100 ELF, so ordered trace và đọc fflags sau từng phép. Misc .S/.D, cả4 FMA opcode ở5 rounding modes, và hai bin memory offset6 đều có test PASS mới. Bảy nhóm trong ảnh hiện có đủ145/145 bin với bằng chứng PASS trên các ca đã chạy; không có nghĩa mọi input đều đúng.

Phần arithmetic phát hiện5 nhóm mismatch,56 tổ hợp input/rounding; em tách56/56 ca thành ELF một phép FP và đều tái hiện:
1. RDN/RUP bị đảo mã giữa fpnew và DIV/SQRT (10 ca).
2. DIV/SQRT thiếu xử lý RMM, rơi vào truncation (4 ca).
3. Input infinity làm set thừa OF dù numeric result đúng (30 ca).
4. Division ra subnormal exact vẫn set UF (10 ca).
5. FSQRT.S không xử lý NaN-boxing sai, trảzero thay canonical NaN (2 ca).

Source giải thích khớp reproducer: rm truyền thẳng nhưng hằng PLUSINF/MINUSINF đảo2/3; rm4 không có nhánh; các nhánh infinity/denormal set OF/UF trực tiếp; is_boxed_i được khai báo nhưng không dùng trong DIV/SQRT. Em chưa sửa RTL hoặc waive failure. Logs, input/result/fflags, hash ELF, disassembly và source lines đã lưu riêng để anh review.
