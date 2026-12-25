from pathlib import Path
import importlib.util
import subprocess
import tempfile
import sys
import json
import shutil
import os

HERE = Path(__file__).resolve().parents[1]
ORG = HERE / 'tools/organize_fusiondv.py'
PIPE = HERE / 'tools/sequence_pipeline_v092.py'
ADAPTER = Path(os.environ.get('FUSIONDV_ADAPTER', HERE / 'fusiondv_sequence_v091.py'))

def test_organize_and_undo():
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        (root / 'fusiondv_agent_v07.py').write_text('print("agent")\n')
        (root / 'slides.pdf').write_bytes(b'pdf data')
        (root / 'diagram.png').write_bytes(b'png data')
        (root / 'benchmarks_v08').mkdir()
        (root / 'benchmarks_v08/trials.csv').write_text('keep')
        p = subprocess.run([sys.executable, str(ORG), 'scan', '--root', tmp],capture_output=True,text=True)
        assert p.returncode == 0, p.stderr
        assert (root / 'slides.pdf').exists()
        p = subprocess.run([sys.executable, str(ORG), 'apply', '--root', tmp],capture_output=True,text=True)
        assert p.returncode == 0, p.stderr
        assert (root / 'docs/reports/slides.pdf').exists()
        assert (root / 'assets/images/diagram.png').exists()
        assert (root / 'fusiondv_agent_v07.py').exists()
        assert (root / 'benchmarks_v08/trials.csv').exists()
        assert (root / 'PROJECT_INDEX.md').exists()
        journal = list((root / '.fusiondv').glob('organize_*.json'))
        assert len(journal)==1
        p = subprocess.run([sys.executable, str(ORG), 'undo', '--root', tmp,'--journal',str(journal[0])],capture_output=True,text=True)
        assert p.returncode == 0, p.stderr
        assert (root / 'slides.pdf').exists()
        assert (root / 'diagram.png').exists()
        assert not (root / 'docs/reports/slides.pdf').exists()

def test_checker_inspect():
    with tempfile.TemporaryDirectory() as tmp:
        tr = Path(tmp) / 'spike.trace'
        tr.write_text('''core   0: 0x0000000080000000 (0x00002283) lw t0, 0(a0)
core   0: 3 0x0000000080000000 (0x00002283) x5 0x0000000000000001
core   0: 0x0000000080000004 (0x005283b3) add t2, t0, t0
core   0: 3 0x0000000080000004 (0x005283b3) x7 0x0000000000000002
''')
        p = subprocess.run([sys.executable, str(PIPE), 'inspect', '--adapter', str(ADAPTER), '--trace', str(tr)],capture_output=True,text=True)
        assert p.returncode == 0, p.stderr
        r=json.loads(p.stdout)
        assert r['status']=='HIT',r
        assert r['retired_lw']==1
        assert r['diagnostics_v092']['decoded_load_opcodes']['lw']==1

test_organize_and_undo()
test_checker_inspect()
print('PASS: organization plan/apply/undo, and synthetic Spike RAW HIT diagnostic')
