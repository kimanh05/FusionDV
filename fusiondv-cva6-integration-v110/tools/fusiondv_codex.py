"""Schema-bound Codex CLI planner using the existing ChatGPT login; never API fallback."""
import json
import math
import os
from pathlib import Path
import signal
import subprocess
import tempfile
import time

from fusiondv_openai import strict_schema


def preflight(model=None):
    """Read-only local checks; no inference and no credential contents in logs."""
    version = subprocess.run(['codex', '--version'], capture_output=True, text=True, timeout=10, check=True)
    help_text = subprocess.run(['codex', 'exec', '--help'], capture_output=True, text=True, timeout=10, check=True).stdout
    for flag in ('--output-schema', '--json', '--ephemeral', '--ignore-user-config', '--output-last-message'):
        if flag not in help_text:
            raise RuntimeError('Codex CLI missing required option: ' + flag)
    status = subprocess.run(['codex', 'login', 'status'], capture_output=True, text=True, timeout=10)
    if status.returncode or 'ChatGPT' not in status.stdout + status.stderr:
        raise RuntimeError('Codex requires an existing ChatGPT login; run codex login')
    return version.stdout.strip()


def choose(model, effort, system, user, schema, out, stem, timeout, metrics):
    if not math.isfinite(timeout) or timeout <= 0:
        raise ValueError('Codex timeout must be positive and finite')
    tick = time.monotonic()
    metrics.update(provider='codex_cli', model=model or 'CLI default', request_attempts=1,
                   cost_usd_list_price=None, billing='ChatGPT quota; API price not applicable')
    try:
        with tempfile.TemporaryDirectory(prefix='fusiondv-codex-') as td:
            root = Path(td)
            schema_path, answer = root / 'schema.json', root / 'answer.json'
            wire_schema = strict_schema(schema)
            schema_path.write_text(json.dumps(wire_schema))
            argv = ['codex', 'exec', '--ignore-user-config', '--ephemeral', '--skip-git-repo-check',
                    '--sandbox', 'read-only', '--json', '--color', 'never',
                    '-c', 'approval_policy="never"', '-c', 'forced_login_method="chatgpt"',
                    '-c', 'model_provider="openai"', '-c', 'features.shell_tool=false', '-c', 'features.apps=false',
                    '-c', 'features.plugins=false', '-c', 'features.multi_agent=false',
                    '-c', 'web_search="disabled"', '-c', 'model_reasoning_effort=' + json.dumps(effort),
                    '--output-schema', str(schema_path), '--output-last-message', str(answer)]
            if model:
                argv += ['--model', model]
            argv += ['-']
            env = os.environ.copy()
            for key in ('OPENAI_API_KEY', 'CODEX_API_KEY'):
                env.pop(key, None)
            prompt = (system + '\nReturn JSON only. Use null for omitted knobs. '
                      'Do not use tools.\n' + user)
            # Persist the exact request contract, never the credential-bearing environment.
            (out / (stem + '.request.json')).write_text(json.dumps(
                dict(argv=argv, stdin=prompt, schema=wire_schema, timeout=timeout), indent=2) + '\n')

            def save_output(stdout, stderr):
                (out / (stem + '.events.jsonl')).write_text(stdout)
                (out / (stem + '.stderr.txt')).write_text(stderr)
                if answer.exists():
                    (out / (stem + '.answer.txt')).write_text(answer.read_text())

            proc = subprocess.Popen(argv, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                                    text=True, cwd=root, env=env, start_new_session=True)
            try:
                stdout, stderr = proc.communicate(prompt, timeout=timeout)
            except subprocess.TimeoutExpired:
                try:
                    os.killpg(proc.pid, signal.SIGKILL)
                except ProcessLookupError:  # process exited between the timeout and signal
                    pass
                stdout, stderr = proc.communicate()
                metrics.update(timed_out=True, exit_code=proc.returncode)
                save_output(stdout, stderr)
                raise subprocess.TimeoutExpired('codex exec', timeout) from None
            metrics['exit_code'] = proc.returncode
            save_output(stdout, stderr)
            completed = False
            for line in stdout.splitlines():
                event = json.loads(line)
                if event.get('model'):
                    metrics['model'] = event['model']
                if event.get('type') == 'turn.completed':
                    completed = True
                    metrics['usage'] = event.get('usage')
                if event.get('type') in ('error', 'turn.failed'):
                    raise RuntimeError('Codex CLI failed: ' + json.dumps(event)[:350])
            if proc.returncode:
                raise RuntimeError('Codex CLI failed (authentication/quota/process error): ' + stderr[-350:])
            if not completed:
                raise ValueError('Codex CLI did not complete its planning turn')
            if not answer.exists():
                raise ValueError('Codex CLI did not return a planner decision')
            raw = json.loads(answer.read_text())
            import fusiondv_schema
            fusiondv_schema.validate(raw, wire_schema)
            raw['knobs'] = {k: v for k, v in raw['knobs'].items() if v is not None}
            fusiondv_schema.validate(raw, schema)
            (out / (stem + '.json')).write_text(json.dumps(raw, indent=2) + '\n')
            return raw
    finally:
        metrics['seconds'] = round(time.monotonic() - tick, 3)
