#!/usr/bin/env python3
"""Resume v121 with its exact frozen file set; ignore unrelated added files."""
import json,sys,time
from pathlib import Path
import cva6_benchmark_v121 as b
if '--out' not in sys.argv:raise SystemExit('Use the original command with --out and --resume')
root=Path(sys.argv[sys.argv.index('--out')+1]).resolve()
manifest=json.loads((root/'manifest.json').read_text())
if '--resume' not in sys.argv:raise SystemExit('--resume required')
# Never ignore drift to a file actually used by the original experiment.
b.pins=lambda:{f:b.p.sha(f) for f in manifest['source_pins']}
with (root/'resume_audit.jsonl').open('a') as log:
 log.write(json.dumps(dict(helper_sha256=b.p.sha(__file__),at_unix=time.time(),argv=sys.argv,frozen_file_set=len(manifest['source_pins'])))+'\n')
raise SystemExit(b.main())
