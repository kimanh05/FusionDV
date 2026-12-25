# Capability audit: DRVFuzz, Cascade, BMC proxy trên CVA6 open-source

Chỉ đọc code/config/output hiện có. Không thay backend,distribution,AIPS,target steering hay production registry; không chạy generator,solver,DUT hoặc model.202 bins trong bảng `r7/review/backend_capability_202_20261111/backend_mapping_202.tsv`. Đây là review overlay, không phải capability registry mới. Input hashes và pin_checks.json đi cùng.

## DUT và authority

Đã tái tính SHA256 binary audit và replay, cùng `62842db58aaa956a2fb5a0c2033cc5a436cac9863471c765002021db83b46b8a`. Frozen build vẫn cv64a6_imafdc_sv39,WT,ariane_testharness; không phải VtSingleCPU. Previous applicability table được giữ làm cột review lịch sử, không lấy classification đó làm bằng chứng backend.

COV050–056/085–087,Feature List,TP026–028/044–045 là requirements kế thừa từ VtCPU. Địa chỉ matrix, expected peripheral operations và “31 executable candidates” là scenario đề xuất, không chứng minh generator support. Open-source facts thực tế là RTL decoder/controller/CSR, sampler bind, TB address routing/error slave và pinned config đã kiểm chứng. FENCE.T có thực trong DUT, nhưng không mặc nhiên có trong backend/Spike. Peripheral mismatch không tự chứng minh ngoài scope; backend thiếu đường sinh và platform thiếu prerequisite là hai chiều độc lập.

## DRVFuzz

`src/impls/cva6/config.rs:81–115`: RV64 active list I,M,F,D,C,Zicsr,Zifencei. RV32 list có atomics/B/... không được dùng bởi adapter `--isa rv64`. RV64 hiện không có Zaamo/Zalrsc nên **không AMO/LRSC trong arm hiện tại**. Integer/FP/compressed load/store có code path; `instruction.rs:487+` lọc branches,jumps,ECALL,EBREAK,MRET,WFI và các special forms. Template có startup jump/trap handler, không có nghĩa random generator tạo privileged control flow.

Memory user range0x80002000..0x8fffffff là giới hạn cấp phát; không phải phân phối toàn range. `riscv_impls_vec.rs:535–545` chọn mem_size bytes gần cuối range, word-align. Base TOML mem_size64, effective range testcase hiện có **0x8fffffb8..0x8ffffff7**. Không chạm RAM end-minus1 0x8fffffff, càng không tới MMIO/ROM. Memory register/access limit setup nhằm hợp lệ/aligned; SDModel operand boundary không biến thành target-address steering.

Adapter `fusiondv_backends.py:120–215` expose profile GENERAL/FP_CONVERSIONS,sdmodel,sdmodel_probability,insts_per_extension,csr_groups(machine/floating/debug). Không expose mem_size,address range,PMP deny,MMIO,exact coverage target,opcode weights hoặc seed. DRVFuzz dùng rand::rng(), campaign seed không làm nó deterministic. FP_CONVERSIONS post-filter loại CSR/nonconversion, không phải memory backend. Một số generated mnemonic có thể không tương thích Spike/config; cần common replay.

Không có custom opcode0x0B/FENCE.T hoặc custom CSR0x7C3/4 stimulus contract. Machine CSR random không bằng PMP-deny sequence có expected trap. Trap handler của port skip offending instruction và exit cuối tohost1: “SUCCESS” không tự chứng minh selfcheck/architectural agreement; các claims vẫn cần oracle gate.

Bằng chứng output: `r7/closure/regression_20261111_session01/drvfuzz_00/round_001/attempt_1/generator/generated/testcase.json` echo active extensions,mem_range,config và test lines. Binaries/config hashes match pinned GENERAL profile. DUT log ở đó abort socket trước execution, không live capability proof. Các GPT101/102 lịch sử có common replay của GENERAL/FP_CONVERSIONS, nhưng không có claim target202 hit. Source Rust snapshot không có tuyên bố bit-for-bit rebuild reproducibility; output echo là corroboration active paths của binary pin.

## Cascade: upstream ≠ adapter ≠ live

Upstream `cascade/util.py` có AMO/LRSC opcode lists; privilege state, delegation,tvec,xret và exception machinery có trong code. **Nhưng active `randomize/pickisainstrclass.py:24–25` gán AMO/AMO64=0**. Không được suy enumerated instruction là instruction được sinh. Cấu hình/pins của5 source quan trọng đều match cva6_sequence_cascade_v117.json.

`pickmemop.py:33–59`: loads từ free memory hoặc store locations; stores từ allocated store slots. `pickstoreaddr.py` alignment bits bằng access size, không misaligned requests. MemoryView offsets nằm0..memsize; `basicblock.py` gán producer targets từ memop_addrs; relocation/design base được handoff kiểm0x80000000. Adapter memsize32768..1048575 nên vùng này ở RAM gần base, không tới134 memory holes tại MMIO/ROM hoặc RAM matrix middle/end. Không expose absolute base/range/boundary.

Adapter `fusiondv_backends.resolve_knobs` force authorize_privileges=False. `pickisainstrclass.py:103+` chặn delegation/tvec/epc/xret/exception khi flag này false. Upstream có code path không đồng nghĩa FusionDV mở nó. Handoff dùng native Cascade generator, reserve tohost/signature region, patch final block để common runner và quan sát state; không phải same native Cascade DUT fork. Không thay code trong audit này.

Knobs thực sự: memsize,nmax_bbs,max_num_instructions,no_dependency_bias; seed qua deterministic seed_for. nmax_bbs/instruction cap tương tác theo adapter. Không có MMIO selector,PMP program,trap strategy,custom opcode FENCE.T hoặc custom CSR target. Privileged/exception design profiling upstream không được tự bật. Branch/data dependency generation và spike resolution nhằm execution hợp lệ; không coi target bất kỳ hoặc exception do accidental mismatch là supported scenario.

Upstream classes và effect flags là nguồn mô tả khả năng lý thuyết. Archived `r7/bench/runs/main1/E0/cascade/seed4`/pilot1 có historical common replay evidence cho arm; không được dùng làm proof cho31 candidates/202 bins nếu không có exact trace+HIT binding. No generator probes needed: absence exposed route/address domain và zero weights đã giải đáp câu hỏi;3 seeds không chứng minh absence.

## BMC proxy: mô tả “chỉ JALR” đã lỗi thời so với code hiện tại

Static import PROPERTIES (không solver) cho7 exact targets:

1. JALR preclear bit0=1.
2. JALR preclear bit0=0.
3. BEQ taken.
4. PMP R_allow_load.
5. PMP W_allow_store.
6. PMP LR_Ronly_allow — diagnostic-only, auto_eligible=False, known mismatch.
7. FCVT_D_W minimum — FPnew module proxy.

`cva6_state_proxy_v120.py:137–151`, `cva6_pmp_formal.py`, `cva6_fp_cast_formal.py`. Đây là branch/PMP/FP bounded module proxies, không full-core BMCFuzz. Target profile name cũ vẫn chứa JALR, không dùng tên profile để suy tất cả capability. `bmc_available` chỉ cho registered,autoeligible,still-open,preflight passing targets; current target availability không được chứng minh chỉ từ PROPERTIES.

Giao tập PROPERTIES với202 bin **rỗng**. PMP allow property không tự mở arbitrary PMP-deny hoặc memory-map scenario; FP minimum không mở FENCE.T. Không chạy solver và không tính7 property đều live VERIFIED_EXECUTABLE.

## Mapping202 và số lượng support

|Nhóm/backend|VERIFIED_EXECUTABLE|SUPPORTED_UNVERIFIED|UNSUPPORTED|UNRESOLVED|
|---|---:|---:|---:|---:|
|Memory134 DRVFuzz|0|0|130|4|
|Memory134 Cascade|0|0|130|4|
|Memory134 BMC proxy|0|0|134|0|
|FENCE.T68, mỗi backend|0|0|68|0|

UNSUPPORTED nghĩa không có **đường sinh scenario phù hợp trong adapter/config hiện tại**, không phải bin unreachable trên DUT hoặc không bao giờ có incidental hit.4 generic memory bins UNRESOLVED cho DRVFuzz/Cascade: cp_outcome.access_fault,cp_bus_response.error,unmapped_data_access_fault,beyond_RAM_fetch_bus_error_case. Random CSR/trap/template interaction hoặc malformed execution có thể tạo incidental diagnostic hit; chưa có supported reproducible path đủ để nâng SUPPORTED_UNVERIFIED. Không dùng lý thuyết fault như bằng chứng valid testcase.

Không dùng BLOCKED_BY_TESTBENCH làm primary backend status khi backend đã thiếu generator path trước: platform/IRQ/trigger prerequisites nằm trong cột riêng từng dòng. Với202 bin, không có backend-supported route nào chỉ còn chờ TB được chứng minh trong audit này. Các68 fence bins cần opcode cho decode/field/effect/activity, custom CSR hoặc trigger context cho pad/highzero/U-exit; không sai rằng mọi bin đều cần execute0x0B. Mọi134 memory bins có exact sampler predicate và địa chỉ/scenario từ previous pinned audit, không lấy requirement làm generator fact.

31 candidates trước gồm24X-denied+6ROM W/AMO-denied+1generic fault. **0/31 có scenario backend cụ thể được xác minh**. Denied X cần intentional control target ngoài RAM/PMA and expected handler; ROM-deny cần PMP setup; cả3 adapter hiện không có binding. Một dòng generic fault giữ UNRESOLVED thay vì kết luận vô phương.

## Đáng thử tiếp với backend nguyên bản?

Không có target nào trong202 đủ căn cứ recommend một campaign target-directed bằng3 backend hiện tại. Tăng seeds/memsize trong bounds không mở peripheral domains hay custom opcode. Có thể tiếp tục general regression ở69 holes ngoài hai nhóm nếu registry/capability và Known Issues cho phép, nhưng không hứa nó đóng202 bin. Không đổi distribution,AIPS,privilege flag hoặc viết directed giả danh backend để đạt coverage.

Nếu sau này cần mở capability phải là task riêng được duyệt, có upstream/config/adapter contract và replay evidence; audit này không triển khai. Target scope, backend support, simulator execution và qualified credit vẫn là4 quyết định độc lập. Production registry chưa được cập nhật.

## Artifacts và kiểm tra

Review script chỉ đọc nguồn và import registry properties; không gọi subprocess/model. Full TSV202 unique IDs, statuses và evidence/reasons. Input hashes khóa source/config/profile tại thời điểm audit; pin_checks xác nhận nguồn Cascade quan trọng và binary/config DRVFuzz. DUT SHA kiểm lại trực tiếp. Báo cáo là snapshot; code hiện tại khác assumptions của báo cáo cũ, đặc biệt BMC7properties. Không tuyên bố scan exhaustive mọi historical ELF; không thấy evidence không phải proof absence, vì vậy không cấp VERIFIED_EXECUTABLE cho exact target.
