#!/usr/bin/env python3
"""Summarize isolated FP failures and passing evidence; never change frozen coverage."""
import collections,csv,importlib.util,json,re,shutil,subprocess
from pathlib import Path
R=Path.home()/'fusiondv-cva6-integration-v110';C=Path.home()/'riscv-tools/cva6-pulp-v1.0.0';OLD=R/'reports/scope_continue_20261104';O=R/'reports/mentor_fp_check_20261104'
s=importlib.util.spec_from_file_location('check',R/'tools/mentor_fp_check_20261104.py');a=importlib.util.module_from_spec(s);s.loader.exec_module(a);m=a.m;br=m.br
V='vendor/openhwgroup/cvfpu/src/'
def classify(c):
    if c['test'].startswith('repro_fsqrt_s_unboxed'):return 'NAN_BOXING_INPUT_IGNORED'
    if c['label'] in ('pi','ni'):return 'SPURIOUS_OF_ON_INFINITY'
    if c['op'].startswith('fdiv.') and c['label']=='sub':return 'SPURIOUS_UF_ON_EXACT_SUBNORMAL'
    if c['rm'] in ('rdn','rup'):return 'RDN_RUP_ENCODING_SWAP'
    if c['rm'] in ('rmm','dyn'):return 'RMM_NOT_IMPLEMENTED_DEFAULT_TRUNCATION'
    return 'UNCLASSIFIED'
def source(file,lo,hi):
    p=C/file;lines=p.read_text().splitlines();return dict(file=str(p),sha256=m.sha(p),lines=[[j,lines[j-1]] for j in range(lo,hi+1)])
def main():
    original=m.load(O/'results.json');extra=m.load(O/'isolated_results.json');allrows=original+extra
    assert len(allrows)==100 and len({r['elf_sha256'] for r in allrows})==100
    bad=[c for r in original for c in r['case_checks'] if c['status']=='MISMATCH'];assert len(bad)==56
    isolated=[r for r in extra if r['kind']=='ISOLATED_PREVIOUS_MISMATCH'];assert len(isolated)==56 and all(r['case_checks'][0]['status']=='MISMATCH' for r in isolated)
    reasons={
      'RDN_RUP_ENCODING_SWAP':dict(reason='fpnew RDN=2/RUP=3 passed unchanged to DIV/SQRT, whose constants PLUSINF=2/MINUSINF=3. Encodings are reversed; positive rounded results follow opposite direction.',source=[source(V+'fpnew_pkg.sv',136,146),source(V+'fpnew_divsqrt_multi.sv',277,293),source(V+'fpu_div_sqrt_mvp/hdl/defs_div_sqrt_mvp.sv',17,21),source(V+'fpu_div_sqrt_mvp/hdl/norm_div_sqrt_mvp.sv',401,420)]),
      'RMM_NOT_IMPLEMENTED_DEFAULT_TRUNCATION':dict(reason='RM=4 (RMM) has no branch in normalization rounding case; default roundUp=0 truncates. Reproduces original RMM FSQRT.D one-ULP error and halfway division errors.',source=[source(V+'fpu_div_sqrt_mvp/hdl/norm_div_sqrt_mvp.sv',401,420)]),
      'SPURIOUS_OF_ON_INFINITY':dict(reason='Infinity input special path sets Exp_OF_S=1; output flag wires Exp_OF_S straight into OF. FDIV(+/-inf,1) and FSQRT(+inf) return correct infinity but fflags=4 versus0.',source=[source(V+'fpu_div_sqrt_mvp/hdl/norm_div_sqrt_mvp.sv',140,172),source(V+'fpu_div_sqrt_mvp/hdl/norm_div_sqrt_mvp.sv',467,468)]),
      'SPURIOUS_UF_ON_EXACT_SUBNORMAL':dict(reason='Denormal normalization path asserts Exp_UF_S unconditionally and publishes it without requiring inexact. minSubnormal/1 is exact: numeric bits agree but RTL UF=2, Spike flags0.',source=[source(V+'fpu_div_sqrt_mvp/hdl/norm_div_sqrt_mvp.sv',258,269),source(V+'fpu_div_sqrt_mvp/hdl/norm_div_sqrt_mvp.sv',467,468)]),
      'NAN_BOXING_INPUT_IGNORED':dict(reason='is_boxed_i is declared but unused in fpnew_divsqrt_multi; operand bits pass directly to the unit. Unboxed FP32 inputs with low32=0 produce +0 rather than canonical NaN. Both historical operands reproduce independently.',source=[source(V+'fpnew_divsqrt_multi.sv',29,36),source(V+'fpnew_divsqrt_multi.sv',99,108),source(V+'fpnew_divsqrt_multi.sv',154,165)])}
    for c in bad:c['failure_family']=classify(c)
    assert 'UNCLASSIFIED' not in {classify(c) for c in bad}
    for key,v in reasons.items():
        relevant=[c for c in bad if classify(c)==key];v['matrix_case_count']=len(relevant);v['representative']=relevant[0]
        idx=bad.index(relevant[0]);r=isolated[idx];v['isolated_test']=r['name'];v['elf']=r['elf'];v['elf_sha256']=r['elf_sha256'];v['strict_first_mismatch']=r['strict_first_mismatch'];v['verified_by']='Whole ordered trace + result + explicit fflags read; independent one-operation ELF reproducer'
        dis=subprocess.check_output(['riscv64-unknown-elf-objdump','-d',r['elf']],text=True);m.save(O/(key+'_evidence.json'),dict(**v,disassembly=dis))
    m.save(O/'failure_families.json',reasons);m.save(O/'mismatch_cases.json',bad)
    before=br.read_covergroups(OLD/'cumulative_scoped_validated.dat');passed=[r for r in allrows if r['strict_pass']]
    after=br.merge_covergroups([before]+[br.read_covergroups(Path(r['coverage_output'])) for r in passed])
    lines=(OLD/'cumulative_scoped_validated.dat').read_text().splitlines();out=[lines[0]]
    for line in lines[1:]:
        match=br.C_RE.fullmatch(line)
        if match:
            meta=match[1];bid=dict(z.split('\x02',1) for z in meta.split('\x01')[1:])['h'];out.append("C '"+meta+"' "+str(after[bid]))
    (O/'validated_merged.dat').write_text('\n'.join(out)+'\n');assert br.read_covergroups(O/'validated_merged.dat')==after
    groups=[]
    for group in a.GROUPS:
        ids=[k for k in before if k.startswith(group+'.')];groups.append(dict(group=group,total=len(ids),before=sum(before[k]>0 for k in ids),after=sum(after[k]>0 for k in ids),new_bins=[k for k in ids if not before[k] and after[k]],missing=[k for k in ids if not after[k]]))
    pins=m.load(O/'protected_sha256.json');assert all(m.sha(p)==h for p,h in pins.items())
    assert all(m.sha(r['elf'])==r['elf_sha256'] for r in allrows)
    # Validate original per-run checkpoint evidence without changing it.
    assert all(m.sha(p)==h for cp in (O/'runs').glob('*/checkpoint.json') for p,h in m.load(cp)['evidence'].items())
    summary=dict(programs=100,DUT_completion=sum(r['dut_completion'] for r in allrows),spike_exit0=sum(r['spike']['returncode']==0 for r in allrows),strict_pass=len(passed),strict_rejected=100-len(passed),matrix_fp_cases=1085,matrix_result_flags_match=1029,matrix_mismatch_cases=56,isolated_mismatch_reproduced=56,additional_positive_control_cases=20,failure_family_counts={k:v['matrix_case_count'] for k,v in reasons.items()},groups=groups,validated_before=sum(v>0 for v in before.values()),validated_after=sum(v>0 for v in after.values()),originals_unchanged=True,tested_ELFs_unchanged=True,checkpoint_evidence_unchanged=True,full_ISA_signoff=False)
    m.save(O/'final_summary.json',summary)
    rows=[]
    for r in allrows:
        rows.append(dict(test=r['name'],kind=r['kind'],strict_pass=r['strict_pass'],DUT_completion=r['dut_completion'],spike_rc=r['spike']['returncode'],cases=len(r['case_checks']),mismatch_cases=sum(c['status']=='MISMATCH' for c in r['case_checks']),elf=r['elf'],elf_sha256=r['elf_sha256'],evidence=r['directory']))
    with (O/'program_results.tsv').open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]),delimiter='\t');w.writeheader();w.writerows(rows)
    txt='''# Kiểm tra riêng các nhóm thiếu PASS evidence — 04/11/2026

Đã chạy thật **100 ELF khác nhau**, tối đa2 worker trên đúng scoped RTL archive/harness đã pin. Cả100 DUT completion và Spike exit0;37 whole-trace PASS,63 bị loại vì mismatch. Không lấy simulator SUCCESS thay validation PASS.

Bộ matrix có1085 phép FP được kiểm cả result và fflags:1029 khớp,56 mismatch. Đã tách **56/56 ca mismatch** thành ELF chỉ có một phép FP và tất cả tái hiện. Đây là56 tổ hợp input/rounding, thuộc5 nhóm vấn đề; không phải56 bug độc lập. Hai control FDIV bổ sung có20 ca đều MATCH. Có test memory riêng kiểm giá trị sau SH/LHU/LH/LD tại offset6.

## Trả lời từng nhóm trong ảnh

| Group | PASS-gated trước | Sau test mới | Kết luận trên ca đã chạy |
|---|---:|---:|---|
'''
    for g in groups:
        conclusion='Misc matrix khớp result/fflags,9 opcode ×9 operand classes' if 'misc' in g['group'] else 'FMA matrix khớp cả4 opcode ×5 rounding modes, có fused-cancellation case' if 'fma' in g['group'] else 'Hai bin offset6 có paired trace PASS và kiểm store/load value' if 'rv64i_mem' in g['group'] else 'Có ca PASS đủ bin nhưng DIV/SQRT vẫn có lỗi ở input/rounding khác'
        txt+=f"| {g['group']} | {g['before']}/{g['total']} | {g['after']}/{g['total']} | {conclusion} |\n"
    txt+='''
**Coverage có PASS evidence đủ bin không có nghĩa opcode đúng với mọi input.** FDIV/FSQRT có control PASS, đồng thời những ca lỗi vẫn giữ FAIL và không merge. Misc/FMA từng thiếu gate không có nghĩa chúng sai; test riêng lần này đã cung cấp bằng chứng dương cho các ca đã chạy.

## Năm nhóm mismatch và giải thích từ source

1. **RDN/RUP bị đảo mã trong đường DIV/SQRT —10 ca.** `fpnew_pkg.sv` định nghĩa RDN=2, RUP=3; `fpnew_divsqrt_multi.sv:285` truyền thẳng rounding mode, trong khi `defs_div_sqrt_mvp.sv:20–21` dùng PLUSINF=2, MINUSINF=3. Ví dụ minSubnormal/2 với RDN: RTL trả minSubnormal, Spike trả0; với RUP thì ngược lại. Cả .S/.D tái hiện.
2. **RMM không có nhánh xử lý —4 ca.** `norm_div_sqrt_mvp.sv:406–419` chỉ xử lý0..3, rm4 rơi vào default roundUp=0. FSQRT.D input0x00007fefffffffff, dynamic frm4: RTL0x1fd69f345147cf7b, Spike0x1fd69f345147cf7c; reproducer mới tái hiện đúng case cũ. Cả FP64 sqrt2/RMM và division halfway được lưu.
3. **Set thừa OF trên input infinity —30 ca.** FDIV(±inf,1) và FSQRT(+inf) có numeric result khớp nhưng RTL fflags=0x04, Spike0. Nhánh infinity ở `norm_div_sqrt_mvp.sv:164` gán Exp_OF_S=1 và dòng468 xuất trực tiếp thành OF.
4. **Set thừa UF khi kết quả subnormal nhưng exact —10 ca.** minSubnormal/1 trả cùng bits minSubnormal; RTL fflags=0x02, Spike0. Nhánh denormal gán Exp_UF_S=1, không gate theo inexact khi xuất flags.
5. **Không xử lý input NaN-boxing sai ở FSQRT.S —2 ca.** Inputs0x00007ff800000000 và0x0000fff000000000: RTL0xffffffff00000000 (+0), Spike0xffffffff7fc00000 (canonical NaN), flags đều0. `is_boxed_i` chỉ được khai báo mà không dùng trong `fpnew_divsqrt_multi.sv`; dữ liệu operand được truyền thẳng xuống unit. Hai reproducer chỉ có một phép tính đều tái hiện, không có ECALL/debug gây nhiễu.

Đây là giải thích source phù hợp trực tiếp với reproducer, chưa có waveform hoặc bản sửa RTL để tuyên bố fix/root-cause signoff. Không sửa RTL/vendor, không sửa expected và không thêm waiver.

Đối chiếu chuẩn: [F extension — rounding modes](https://docs.riscv.org/reference/isa/unpriv/f-st-ext.html), [underflow cần tiny và inexact](https://docs.riscv.org/reference/isa/_attachments/riscv-unprivileged.pdf), [D extension — NaN boxing](https://docs.riscv.org/reference/isa/v20260120/unpriv/d-st-ext.html#_nan_boxing_of_narrower_values). RDN=010, RUP=011, RMM=100. Các NaN-boxing/rounding checks chỉ áp cho các phép tương ứng, không blanket-mask FPR hay flags.

## Coverage và provenance

Chỉ37 whole-trace PASS ELFs được đưa vào union mới. Native model giữ2219 bin,6 native ignore, không áp thêm exclusions. Bảy nhóm mục tiêu có145/145 bin có bằng chứng PASS, tăng68 bin so với tập validated cũ. Toàn bộ union validated mới1257/2219 raw,1257/2213 native-applicable; đây là phần mở rộng sau E0. E0 frozen856/2275 và hash đã chốt không đổi; không merge universe2275 với2219.

`validated_merged.dat` là native data mới, giữ counters và metadata. 63 rejected ELFs gồm7 matrix/repro và56 isolated mismatches; không có coverage của các ELF này trong union validated mới. Những ca output khớp nằm trong matrix FAIL cũng không được tự cộng vào PASS coverage; các control PASS là ELF độc lập, các failure gốc vẫn lưu đủ.

Gate bắt đầu entry, giữ mọi commit kể cả PC thấp sau entry và dừng FIRST write tohost (phải bằng1). So exact PC/opcode/privilege/GPR/FPR; explicit csrr fflags sau mỗi phép, clear fflags trước phép tiếp theo; không đọc timing counters. Không thay trace mismatch bằng self-check. Test memory có oracle giá trị độc lập. Đây chưa phải full CSR/memory/PTE/trap signoff.

## Bằng chứng và tái lập

- `program_results.tsv`:100 program, gate, hash ELF và run directory.
- `case_results.tsv/json`:1085 ca trong matrix gốc, result và fflags hai phía.
- `isolated_results.json`:56 negative repro và2 positive control.
- `failure_families.json`, `*_evidence.json`: source excerpt có số dòng/SHA, đại diện first mismatch và disassembly reproducer.
- `final_summary.json`: counters và coverage theo group.
- Trong WSL: `tests/*/test.S`, ELF, compile log; `runs/*/attempt-*/` chứa full logs, native coverage và `strict_result.json`.

```bash
python3 ~/fusiondv-cva6-integration-v110/tools/mentor_fp_check_20261104.py
python3 ~/fusiondv-cva6-integration-v110/tools/mentor_fp_check_20261104.py --isolate
python3 ~/fusiondv-cva6-integration-v110/tools/mentor_fp_report_20261104.py
```

Pinned baseline/binary/archive, tested ELFs và checkpoint evidence đã kiểm SHA lại sau chạy: không đổi. Source generator/report mới và tests mới chỉ nằm trong report riêng; các kết quả trước giữ nguyên.
'''
    (O/'REPORT_VI.md').write_text(txt)
    message='''Anh ơi, em đã kiểm riêng các nhóm thiếu PASS evidence bằng100 ELF, so ordered trace và đọc fflags sau từng phép. Misc .S/.D, cả4 FMA opcode ở5 rounding modes, và hai bin memory offset6 đều có test PASS mới. Bảy nhóm trong ảnh hiện có đủ145/145 bin với bằng chứng PASS trên các ca đã chạy; không có nghĩa mọi input đều đúng.

Phần arithmetic phát hiện5 nhóm mismatch,56 tổ hợp input/rounding; em tách56/56 ca thành ELF một phép FP và đều tái hiện:
1. RDN/RUP bị đảo mã giữa fpnew và DIV/SQRT (10 ca).
2. DIV/SQRT thiếu xử lý RMM, rơi vào truncation (4 ca).
3. Input infinity làm set thừa OF dù numeric result đúng (30 ca).
4. Division ra subnormal exact vẫn set UF (10 ca).
5. FSQRT.S không xử lý NaN-boxing sai, trảzero thay canonical NaN (2 ca).

Source giải thích khớp reproducer: rm truyền thẳng nhưng hằng PLUSINF/MINUSINF đảo2/3; rm4 không có nhánh; các nhánh infinity/denormal set OF/UF trực tiếp; is_boxed_i được khai báo nhưng không dùng trong DIV/SQRT. Em chưa sửa RTL hoặc waive failure. Logs, input/result/fflags, hash ELF, disassembly và source lines đã lưu riêng để anh review.
'''
    (O/'MENTOR_MESSAGE_VI.md').write_text(message)
    deliver=Path.cwd()/'mentor_fp_check_20261104';deliver.mkdir(exist_ok=True)
    for p in O.iterdir():
        if p.is_file() and p.suffix in ('.md','.json','.tsv','.dat'):shutil.copy2(p,deliver/p.name)
    print(json.dumps(summary),flush=True)
if __name__=='__main__':main()
