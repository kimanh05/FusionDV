"""One command validates both orchestrator backends without generation/DUT."""
import subprocess,sys
from pathlib import Path
for backend in ('DATA','SEQUENCE'):
    subprocess.run([sys.executable,str(Path(__file__).with_name('cva6_orchestrator_v116.py')),'--dry-run','--mock-qwen','--mock-backend',backend,'--round','round1j'],check=True)
