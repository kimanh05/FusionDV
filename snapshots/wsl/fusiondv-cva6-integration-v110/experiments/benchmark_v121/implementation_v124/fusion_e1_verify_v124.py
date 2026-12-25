import collections, hashlib, json, re
from pathlib import Path
R=Path('/home/kiman/fusiondv-cva6-integration-v110')
out=R/'experiments/benchmark_v121/e1_instruction_audit_v124'
audit=json.loads((out/'instructions.json').read_text())
rows=[]
for row in audit['rows']:
    trace=Path(row['dut_result']).parent/'trace_rvfi_hart_00.dasm'
    lines=trace.read_text().splitlines();headers=[];companions=[];traps=collections.Counter();boot=0;program=0
    for line in lines:
        m=re.match(r'^core\s+0:\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)',line)
        if m:
            pc,insn=(int(x,16) for x in m.groups());headers.append((pc,insn))
            if pc<0x80000000:boot+=1
            else:program+=1
        m=re.match(r'^[0-3]\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)',line)
        if m:companions.append(tuple(int(x,16) for x in m.groups()))
        if ' exception @ ' in line:traps[line.split(' exception @ ')[0]]+=1
    assert headers==companions, 'RVFI header/commit mismatch '+row['test']
    assert len(headers)==row['dynamic_retired']
    rows.append(dict(test=row['test'],rvfi_retired=len(headers),boot_rom_retired=boot,program_and_handlers_retired=program,trap_events=dict(traps),hart='00',companion_records_match=True))
result=dict(tests=len(rows),rows=rows,boot_rom_retired=sum(x['boot_rom_retired'] for x in rows),program_and_handlers_retired=sum(x['program_and_handlers_retired'] for x in rows),trap_events=sum(sum(x['trap_events'].values()) for x in rows),logger=str(Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0/corev_apu/tb/rvfi_tracer.sv')),notes='Single saved hart 00. Logger emits core header only on rvfi.valid; invalid trap events are excluded from retired count. Boot ROM PC < 0x80000000. Program/handlers count retains repeated PCs, loops, setup and final completion instructions. No normalization by testcase count or deduplication.')
result['logger_sha256']=hashlib.sha256(Path(result['logger']).read_bytes()).hexdigest()
(out/'rvfi_crosscheck.json').write_text(json.dumps(result,indent=2))
print(json.dumps({k:v for k,v in result.items() if k!='rows'}))
