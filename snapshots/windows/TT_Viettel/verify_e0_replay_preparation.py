"""Local checks only; does not run WSL, RTL, Spike, or a campaign."""
import ast
from pathlib import Path

root = Path(__file__).parent
for name in ('e0_arch_atomic_replay.py','atomic_arch_campaign.py',
             'atomic_arch_diagnostic.py','atomic_native_signature_build.py'):
    ast.parse((root/name).read_text(encoding='utf-8-sig'))
code = (root/'atomic_ordering_supplement.py').read_text(encoding='utf-8-sig')
g = {}
exec(code[code.index("lines=['.section"):code.index('src=d/')],g)
assert len(g['cases']) == 72
assert sum(line.startswith('sc.') for line in g['lines']) == 8
assert sum(line.startswith('amo') for line in g['lines']) == 72
tree = ast.parse((root/'atomic_arch_campaign.py').read_text(encoding='utf-8-sig'))
nodes = [n for n in tree.body if isinstance(n,(ast.Import,ast.ImportFrom))
         or isinstance(n,ast.FunctionDef) and n.name in ('elf_info','trace_info','inventory')]
selected = ast.unparse(ast.Module(body=nodes,type_ignores=[]))
assert 'coverage_round1g_merged' not in selected
assert 'archtest_atomic_01' not in selected
assert 'diagnostic_run' not in selected
assert 'def main' not in selected
code = (root/'atomic_native_signature_build.py').read_text(encoding='utf-8-sig')
tree = ast.parse(code)
body = [n for n in tree.body if not isinstance(n,ast.Assign) or
        not any(isinstance(t,ast.Name) and t.id in ('r','o','b') for t in n.targets)]
assert 'atomic_arch_20261027' not in ast.unparse(ast.Module(body=body,type_ignores=[]))
compile(ast.Module(body=body,type_ignores=[]),'<builder check>','exec')
code = (root/'atomic_arch_diagnostic.py').read_text(encoding='utf-8-sig')
ns = {'root':Path('/current-cva6'),'out':Path('/fresh-output')}
# Inspect extracted code without reading any actual CVA6 source.
prefix = code[code.index('src = '):code.index('p = out/')]
assert 'subprocess' not in prefix and 'archtest_atomic_01' not in prefix
compile(prefix,'<diagnostic source generator check>','exec')
shell = (root/'run_e0_arch_atomic_replay.sh').read_bytes()
assert b'\r' not in shell
print('PASS: Python syntax; 72 AMO + 8 SC generation; historical main/pilot excluded; fresh builder path substitution; shell LF.')
