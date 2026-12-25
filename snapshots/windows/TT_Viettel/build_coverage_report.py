from pathlib import Path
import csv,json,collections,zipfile,hashlib
from xml.sax.saxutils import escape
from reportlab.pdfgen import canvas
from reportlab.platypus import SimpleDocTemplate,Paragraph,Spacer,Table,TableStyle,PageBreak
from reportlab.lib.styles import getSampleStyleSheet,ParagraphStyle
from reportlab.lib import colors
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.enums import TA_LEFT
from pypdf import PdfReader
O=Path(__file__).resolve().parent/'outputs/report_coverage_20261028'; E=O/'evidence'
def read(name): return list(csv.DictReader((E/name).open(encoding='utf-8-sig',newline='')))
def write(name,rows):
 with (O/name).open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)
bins=read('official_validated_bins.csv'); groups=read('official_validated_covergroups.csv'); sources=read('bin_source_test_seed.csv')
validsources=[r for r in sources if r['campaign']=='architectural_valid']; bybin=collections.defaultdict(list)
for r in validsources: bybin[r['bin']].append(r)
assert len(bybin)==661; assert len(bins)==2275 and len(groups)==38
detail=[]
for r in bins:
 ev=bybin[r['bin']]; first=ev[0] if ev else {}
 detail.append(dict(covergroup=r['covergroup'],bin=r['bin'],validated_status=r['merged_status'],validated_count=int(r['merged_count']),evidence_count=len(ev),example_test=first.get('test',''),seed=first.get('seed',''),asm_sha256=first.get('asm_sha256',''),elf_sha256=first.get('elf_sha256',''),coverage_path=first.get('coverage',''),qualification='PASS-validated' if ev else 'MISS - no qualified evidence'))
write('01_covergroups_38.csv',[dict(covergroup=r['covergroup'],total=int(r['total']),validated_HIT=int(r['merged_hit']),validated_MISS=int(r['miss']),coverage_percent=round(float(r['percent']),4)) for r in groups])
write('02_bins_2275_validated.csv',detail); write('03_evidence_PASS_test_seed.csv',validsources)
write('04_test_inventory.csv',read('architectural_tests.csv')); write('05_E0_excluded.csv',read('constrained_random_tests.csv'))
write('06_evidence_all_classified.csv',sources)
pdfmetrics.registerFont(TTFont('Arial','C:/Windows/Fonts/arial.ttf'));pdfmetrics.registerFont(TTFont('ArialBold','C:/Windows/Fonts/arialbd.ttf'))
pdfmetrics.registerFontFamily('Arial',normal='Arial',bold='ArialBold',italic='Arial',boldItalic='ArialBold')
styles=getSampleStyleSheet()
for name,size,leading,color in [('Body',10,15,'#233348'),('Small',8.2,11.5,'#42546a'),('H',14,20,'#12364e'),('TitleVN',23,30,'#12364e')]:
 styles.add(ParagraphStyle(name,fontName='ArialBold' if name in ['H','TitleVN'] else 'Arial',fontSize=size,leading=leading,textColor=colors.HexColor(color),spaceAfter=8))
story=[]
def p(s,style='Body'): return Paragraph(s,styles[style])
def add(s,style='Body'): story.append(p(s,style))
def table(headers,rows,widths,size=9,compact=False):
 data=[[p(str(x),'Small') for x in headers]]+[[p(escape(str(x)),'Small') for x in row] for row in rows]
 t=Table(data,colWidths=widths,repeatRows=1,hAlign='LEFT')
 t.setStyle(TableStyle([('BACKGROUND',(0,0),(-1,0),colors.HexColor('#e3edf3')),('ROWBACKGROUNDS',(0,1),(-1,-1),[colors.white,colors.HexColor('#f5f8fa')]),('VALIGN',(0,0),(-1,-1),'TOP'),('BOTTOMPADDING',(0,0),(-1,-1),5),('TOPPADDING',(0,0),(-1,-1),5),('LINEBELOW',(0,0),(-1,0),.6,colors.HexColor('#9bb6c8'))]))
 if compact: t.setStyle(TableStyle([('BOTTOMPADDING',(0,0),(-1,-1),1.8),('TOPPADDING',(0,0),(-1,-1),1.8)]))
 story.append(t);story.append(Spacer(1,9))
def page(): story.append(PageBreak())
add('BÁO CÁO TIẾN ĐỘ<br/>FUNCTIONAL COVERAGE','TitleVN')
add('FusionDV tích hợp CVA6 | Gửi mentor Viettel | 28/10/2026','Small')
add('1. Kết quả đủ điều kiện báo cáo','H')
add('<b>29,05% PASS-validated</b> tương ứng <b>661 HIT / 2.275 bins</b>, còn <b>1.614 MISS</b> trong 38 covergroups. Architectural + Atomic có <b>201/205 logical tests PASS (98,05%)</b>. Đây là số validated của chiến dịch hiện tại trên DUT CVA6 open-source; chưa phải xác nhận đạt model Viettel.')
table(['Tập dữ liệu','HIT / 2.275','Tỷ lệ','Điều kiện sử dụng'],[
 ['Architectural + Atomic validated','661','29,05%','Chỉ các test PASS đã kiểm chứng'],
 ['Round1G + Architectural','775','34,07%','Historical observed merged; KHÔNG PASS-validated official'],
 ['E0 observed + Architectural','718','31,56%','Diagnostic/observed; KHÔNG đưa vào validated']], [151,72,57,231])
add('Atomic: <b>18/18 Architectural AMO + 2/2 directed PASS</b>; cg_atomic đạt <b>41/65</b>, cg_atomic_permission đạt <b>19/24</b>. Tổng 201 PASS <b>đã bao gồm 20 Atomic</b>, không cộng thêm lần nữa.')
add('2. Khoảng cách tới mục tiêu &gt;50%','H')
add('Với mẫu số giữ nguyên 2.275, yêu cầu strictly &gt;50% tương đương <b>ít nhất 1.138 HIT</b> (50,02%). Cần thêm <b>477 bin HIT mới được validated</b> từ mốc 661. Khoảng cách 363 bin từ mốc historical 775 chỉ dùng để tham khảo, không thay thế mục tiêu validated.')
add('3. Trạng thái constrained-random','H')
add('Round1G có 506 HIT, là aggregate <b>Round1D + DRVFuzz + PyFlow compressed</b>, không phải pure constrained-random. Giao với Architectural là 392 bin; Architectural bổ sung 269 bin: <b>506 + 661 - 392 = 775</b>. Provenance testcase/oracle lịch sử chưa đầy đủ.')
add('E0 có <b>338 completed</b>, union quan sát riêng E0 là <b>449 HIT</b>; cả 338 có DEV_074_ECALL_TVAL hoặc deviation và chưa qualified PASS. Union E0 + Arch là 718. <b>Constrained-random qualified hiện có 0 test.</b>')
add('Fresh E0 preflight generation và full testlist generation đã bị người dùng Ctrl+C. Log hiện có dừng tại generator, không chứng minh hoàn tất baseline. Báo cáo này không chạy lại mô phỏng dài.','Small')
page()
add('VẤN ĐỀ CÒN MỞ & ĐỀ NGHỊ REVIEW','TitleVN')
add('4. Các lỗi chưa được đóng','H')
table(['Test / phạm vi','Bằng chứng và trạng thái','Hướng xử lý đề nghị'],[
 ['fcvt.l.d_b28-01','SIGNATURE_MISMATCH: word 108, DUT 00000010 / Spike 00000000.','Review FP exception/rounding và oracle; tái hiện trước khi kết luận.'],
 ['zext.h_64-01','DUT ILLEGAL_INSTR; lần chạy ban đầu timeout.','Đối chiếu ISA/extension DUT và testlist; xác nhận phạm vi hỗ trợ.'],
 ['cebreak-01','Timeout; cần phân biệt trap/debug flow và điều kiện kết thúc.','Review harness, trap vector và exit protocol.'],
 ['jalr-01','BUILD_ERROR/compile fail, chưa có kết quả DUT hợp lệ.','Sửa compile/toolchain rồi kiểm chứng lại.'],
 ['RISC-V DV / E0','BUG_OBSERVED: DEV_074_ECALL_TVAL. Signature khớp riêng lẻ chưa đủ thành PASS khi còn deviation.','Review ECALL xtval; chỉ merge sau oracle + deviation policy được chấp thuận.']], [115,205,191])
add('Lưu ý phân loại: summary_final ghi 4 logical tests ngoài PASS (TIMEOUT, BUG_OBSERVED, SIGNATURE_MISMATCH, BUILD_ERROR). failure_triage là snapshot chẩn đoán cũ; nhãn timeout/bug của zext.h và cebreak có khác giữa các snapshot. Báo cáo giữ mô tả hành vi thực tế, không tự đổi trạng thái nguồn.','Small')
add('5. Model Viettel và CVA6 open-source','H')
add('DUT là CVA6 pulp-v1.0.0; collector theo CVA6_Coverage_Matrix_v2.1/VtCPU. Build lưu --coverage-user; không ghi bật CVA6_COV_SPEC_STRICT, CVA6_COV_ARIANE_SOC_MAP, CVA6_COV_KEEP_NA. Cấu hình nguồn mặc định SPEC_STRICT=0 thể hiện scenario coverage, chưa chứng minh đầy đủ nghĩa vụ đặc tả.')
add('Map VtCPU dùng UART 0x10020000, RAM size 0x10000000; map Ariane thay thế dùng UART 0x10000000, RAM size 0x40000000. Cần mentor xác nhận map thực tế, privilege/Sv39/PMP, performance, fence.t và các bin phụ thuộc cấu hình. Source ghi PMP16 nhưng không đủ để khẳng định môi trường compile binary gốc.')
add('DEV_074 phản ánh ECALL xtval quan sát 0x73 thay vì 0 theo model. Cần review nguyên nhân và kỳ vọng trước khi coi là DUT bug, khác model, hay cần waiver. <b>Chưa áp dụng waiver nào; giữ nguyên 2.275 bins.</b> MISS không tự động có nghĩa unreachable.')
add('Đề nghị mentor review applicability từng nhóm/bin và xác nhận hướng sửa stimulus, collector hoặc DUT. Nếu có bin không áp dụng, cần quyết định waiver/N.A. có lý do, bằng chứng, người duyệt và mẫu số được phê duyệt; báo cáo hiện tại không tự loại bin.','Small')
page()
add('CHI TIẾT 38 COVERGROUPS','TitleVN')
add('6. Chỉ tập PASS-validated | Không bao gồm Round1G hoặc E0 observed','Small')
table(['Covergroup','Tổng','HIT','MISS','Coverage'],[[r['covergroup'],r['total'],r['merged_hit'],r['miss'],f"{float(r['percent']):.2f}%"] for r in groups]+[['TỔNG',2275,661,1614,'29,05%']],[245,58,58,65,85],compact=True)
page()
add('KẾ HOẠCH & HỒ SƠ BẰNG CHỨNG','TitleVN')
add('7. Ưu tiên đóng coverage gap','H')
add('Top MISS dưới đây tính từ <b>validated-only</b>. Ưu tiên theo số bin chưa đạt và khả năng áp dụng; số MISS không phải cam kết có thể cover hết bằng stimulus.')
top=sorted(groups,key=lambda r:int(r['miss']),reverse=True)[:10]
table(['Nhóm','MISS','Định hướng review / stimulus'],[[r['covergroup'],r['miss'], {'cg_perf':'Xác nhận counters/events và điểm quan sát DUT','cg_trap_context':'Trap, privilege, context và oracle','cg_memory_map':'Chốt map VtCPU/Ariane trước khi sinh test','cg_sv39':'Page table, translation và privilege','cg_csr':'CSR hợp lệ, quyền truy cập và side effects','cg_pmp':'Số PMP entries, permissions và boundaries','cg_fence_t':'Xác nhận hỗ trợ, encoding và semantics','cg_compressed':'Bổ sung instruction/cross còn MISS','cg_interrupt':'Nguồn interrupt, mask, delegation và trap','cg_exception':'Cause, tval và trap context'}[r['covergroup']]] for r in top],[150,50,311])
add('Bước tiếp theo đề nghị','H')
add('<b>1.</b> Mentor xác nhận phạm vi model và xử lý ECALL_TVAL/4 test ngoài PASS. <b>2.</b> Chạy lại E0 sạch theo từng batch nhỏ, lưu seed, ASM/ELF hash, trace, signature và deviation log. <b>3.</b> Chỉ merge test đủ điều kiện PASS; theo dõi bin mới so với mốc 661. <b>4.</b> Bổ sung directed tests cho nhóm MISS phù hợp để đạt tối thiểu 1.138 validated HIT.')
add('8. Nguồn và kiểm chứng','H')
v=json.loads((O/'verification.json').read_text())
add('Repo WSL: /home/kiman/fusiondv-cva6-integration-v110. Nguồn: experiments/atomic_arch_20261027 và experiments/coverage_campaign_merge_20261028T011248. Fresh status: experiments/e0_fresh_20261028. Thời điểm đối chiếu: '+v['checked_at']+' (Asia/Saigon).','Small')
add('Đã rehash ASM/ELF/RVFI trace và đối chiếu signature DUT/Spike của cả 201 PASS; kiểm tra returncode và không có deviation DEV_* trong log. Cộng độc lập từng native count của 201 test khớp hoàn toàn validated .dat. Kiểm tra riêng tập HIT/union, 38 nhóm và 2.275 tên bin. Không sửa kết quả thô, RTL hoặc chạy lại simulation.','Small')
add('Phụ lục CSV UTF-8 mở bằng Excel: 01 = 38 covergroups; 02 = 2.275 named bins HIT/MISS + evidence mẫu; 03 = toàn bộ ánh xạ bin/test/seed PASS; 04 = inventory test; 05 = E0 bị loại; 06 = mọi nguồn có nhãn campaign. evidence/ lưu bản sao nguyên trạng và hash nguồn trong verification.json. Với bin MISS, trường evidence để trống vì chưa có nguồn HIT qualified.','Small')
def footer(c,doc):
 c.setStrokeColor(colors.HexColor('#cbd7df'));c.line(42,40,553,40);c.setFont('Arial',8);c.setFillColor(colors.HexColor('#42546a'));c.drawString(42,27,'FusionDV / CVA6 • 28/10/2026 • PASS-validated và observed tách riêng');c.drawRightString(553,27,str(doc.page))
pdf=O/'Bao_cao_Functional_Coverage_CVA6_20261028.pdf'
doc=SimpleDocTemplate(str(pdf),pagesize=(595.28,841.89),rightMargin=42,leftMargin=42,topMargin=38,bottomMargin=49,title='Tiến độ Functional Coverage CVA6 - 28/10/2026',author='FusionDV')
doc.build(story,onFirstPage=footer,onLaterPages=footer)
reader=PdfReader(pdf); assert len(reader.pages)==4,len(reader.pages)
text='\n'.join(x.extract_text() for x in reader.pages)
assert '2.275' in text and '29,05%' in text and 'cg_trap_context' in text and 'Tiến' not in ''
(O/'README.txt').write_text('BÁO CÁO COVERAGE 28/10/2026\nValidated: 661/2275 = 29.05%; 1614 MISS; 38 covergroups; 201 PASS/205 logical tests.\nHistorical observed merged: 775/2275 = 34.07%, không phải PASS-validated official.\nCSV UTF-8 BOM có thể mở bằng Excel. Các file 01-06 chứa bảng chi tiết và evidence, phân loại theo campaign.\nBản sao nguồn nguyên trạng ở evidence/. verification.json ghi kiểm chứng và SHA256.\nKhông có waiver, không thay đổi mẫu số, không chạy lại mô phỏng.\n',encoding='utf-8-sig')
with zipfile.ZipFile(O/'Phu_luc_Coverage_CVA6_20261028.zip','w',zipfile.ZIP_DEFLATED) as z:
 for f in O.rglob('*'):
  if f.is_file() and f.suffix not in ['.zip','.png'] and 'preview' not in f.parts: z.write(f,f.relative_to(O))
print(json.dumps(dict(pdf_pages=len(reader.pages),bins=len(bins),groups=len(groups),PASS_evidence_rows=len(validsources),all_evidence_rows=len(sources),output=str(O)),ensure_ascii=False))
