from pathlib import Path
from datetime import datetime
import ast
import shutil

p = Path.home() / 'fusiondv-cva6-integration-v110/tools/cva6_coverage_plan_v113.py'
source = p.read_text(encoding='utf-8')
start = source.index('    payload64 =', source.index('def windows_ollama_choose('))
end = source.index('    if done.returncode != 0:', start)
replacement = '''    # Keep request data in Windows-accessible files, never in process argv.
    import tempfile

    temp_result = subprocess.run(
        ["powershell.exe", "-NoProfile", "-NonInteractive", "-Command",
         "[Console]::OutputEncoding=[System.Text.Encoding]::UTF8; [Console]::Write($env:TEMP)"],
        text=True, encoding="utf-8", capture_output=True, timeout=20, check=True,
    )
    windows_temp = temp_result.stdout.strip().lstrip("\\ufeff")
    if not windows_temp:
        raise RuntimeError("Windows TEMP is empty")
    linux_temp = subprocess.run(
        ["wslpath", "-u", windows_temp], text=True, encoding="utf-8",
        capture_output=True, timeout=20, check=True,
    ).stdout.strip()
    bridge_dir = Path(tempfile.mkdtemp(prefix="fusiondv-ollama-", dir=linux_temp))
    try:
        request_path = bridge_dir / "request.json"
        script_path = bridge_dir / "bridge.ps1"
        request_path.write_text(json.dumps(payload, ensure_ascii=False), encoding="utf-8")
        ps = (
            "$ErrorActionPreference='Stop'\\n"
            "[Console]::OutputEncoding=New-Object System.Text.UTF8Encoding($false)\\n"
            "try {\\n"
            " $body=[System.IO.File]::ReadAllBytes((Join-Path $PSScriptRoot 'request.json'))\\n"
            f" $r=Invoke-RestMethod -Uri 'http://127.0.0.1:11434/api/chat' -Method POST -ContentType 'application/json; charset=utf-8' -Body $body -TimeoutSec {timeout}\\n"
            " [Console]::Write($r.message.content)\\n"
            "} catch { [Console]::Error.WriteLine($_.Exception.Message); exit 1 }\\n"
        )
        script_path.write_text(ps, encoding="utf-8-sig")
        windows_script = subprocess.run(
            ["wslpath", "-w", str(script_path)], text=True, encoding="utf-8",
            capture_output=True, timeout=20, check=True,
        ).stdout.strip()
        done = subprocess.run(
            ["powershell.exe", "-NoProfile", "-NonInteractive", "-ExecutionPolicy",
             "Bypass", "-File", windows_script],
            text=True, encoding="utf-8", capture_output=True, timeout=timeout + 20,
        )
    finally:
        shutil.rmtree(bridge_dir)
'''
updated = source[:start] + replacement + source[end:]
ast.parse(updated)
# Assert that only the requested function changed.
before = ast.parse(source)
after = ast.parse(updated)
for tree in (before, after):
    tree.body = [n for n in tree.body if not isinstance(n, ast.FunctionDef) or n.name != 'windows_ollama_choose']
assert ast.dump(before) == ast.dump(after)
backup = p.with_name(p.name + '.bak-' + datetime.now().strftime('%Y%m%d-%H%M%S'))
shutil.copy2(p, backup)
p.write_text(updated, encoding='utf-8')
print('SOURCE:', p)
print('BACKUP:', backup)
print('Only windows_ollama_choose changed (AST verified)')
