import ast,pathlib,json
r=pathlib.Path('/home/kiman/fusiondv-cva6-integration-v110')
for d in ('src','tools','tests'):
 for f in sorted((r/d).rglob('*.py')):
  t=ast.parse(f.read_text());print(str(f.relative_to(r)),'DOC:',ast.get_docstring(t),'FUNCTIONS:',','.join(n.name for n in t.body if isinstance(n,(ast.FunctionDef,ast.ClassDef))),'IMPORTS:',','.join(ast.unparse(n) for n in t.body if isinstance(n,(ast.Import,ast.ImportFrom))))
