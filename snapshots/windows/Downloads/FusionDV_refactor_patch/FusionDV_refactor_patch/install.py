#!/usr/bin/env python3
"""Safe migration from flat FusionDV sources into /src; run --plan first.

Checks exact original SHA-256 before changing files. Backs up files under
../FusionDV_refactor_backup_TIMESTAMP, preserves benchmark runs & history.
"""
from __future__ import annotations
import argparse
from datetime import datetime
import hashlib
import json
from pathlib import Path
import shutil
import sys

STAGING=Path(__file__).resolve().parent
ROOT=STAGING.parent
MAPPING={
    "fusiondv_agent_v07.py":"src/agent/fusiondv_agent_v07.py",
    "fusiondv_drvfuzz_adapter.py":"src/backends/data/fusiondv_drvfuzz_adapter.py",
    "fusiondv_directed_worker_v06.py":"src/backends/data/fusiondv_directed_worker_v06.py",
    "fusiondv_benchmark_v08.py":"benchmarks/fusiondv_benchmark_v08.py",
    "fusiondv_trace_checker.py":"src/oracles/fusiondv_trace_checker.py",
    "fusiondv_sequence_v091.py":"src/backends/sequence/fusiondv_sequence_v091.py",
    "benchmark.py":"archive/legacy/benchmark.py",
}
DIGESTS=json.loads((STAGING/'original_sha256.json').read_text(encoding='utf-8'))

def sha(path:Path)->str:
    return hashlib.sha256(path.read_bytes()).hexdigest()

def build_plan():
    items=[]
    problems=[]
    for name, destination in MAPPING.items():
        source=ROOT/name
        target=ROOT/destination
        new=STAGING/'payload'/destination
        if not new.is_file():
            problems.append(f"Bundle incomplete: {new}")
            continue
        if source.exists():
            if sha(source)!=DIGESTS[name]:
                problems.append(f"SOURCE MODIFIED, will not overwrite/move: {source}")
            else:
                items.append((source,target,new,name))
        elif target.is_file() and sha(target)==sha(new):
            print(f"ALREADY INSTALLED: {target.relative_to(ROOT)}")
        else:
            problems.append(f"Missing source {source}. Do not guess where it moved.")
    launcher=ROOT/'fusiondv.py'
    if launcher.exists() and sha(launcher)!=sha(STAGING/'payload'/'fusiondv.py'):
        problems.append("Existing fusiondv.py would be overwritten: resolve manually")
    return items,problems

def apply():
    items,problems=build_plan()
    if problems:
        for error in problems: print("BLOCKED:",error)
        return 2
    if not items:
        print("No root source files to migrate. Checking launcher only.")
        launcher=ROOT/"fusiondv.py"
        if launcher.is_file() and sha(launcher)==sha(STAGING/"payload"/"fusiondv.py"):
            print("Already installed; no changes made.")
            return 0
    backup=ROOT.parent / (ROOT.name+'_refactor_backup_'+datetime.now().strftime('%Y%m%d_%H%M%S'))
    if backup.exists():
        print(f"Backup path already exists: {backup}",file=sys.stderr)
        return 2
    targets={dest for _,dest,_,_ in items}
    launcher=ROOT/'fusiondv.py'
    targets.add(launcher)
    # Backup ALL touched current files, including earlier src copies.
    to_backup=[p for p in set([src for src,_,_,_ in items]+list(targets)) if p.exists()]
    for p in to_backup:
        target=backup/p.relative_to(ROOT)
        target.parent.mkdir(parents=True,exist_ok=True)
        shutil.copy2(p,target)
    manifest={"original_project":str(ROOT),"backup":str(backup),
              "backed_up":[str(p.relative_to(ROOT)) for p in to_backup],
              "migrated":[{"old":name,"new":str(dest.relative_to(ROOT))} for _,dest,_,name in items]}
    (backup/'migration_manifest.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    done=[]
    created=[]
    try:
        for src,dest,new,name in items:
            dest.parent.mkdir(parents=True,exist_ok=True)
            if not dest.exists(): created.append(dest)
            shutil.copy2(new,dest)
            done.append(dest)
            if not dest.is_file() or sha(dest)!=sha(new):
                raise RuntimeError(f"postcopy verification failed: {dest}")
        if not launcher.exists(): created.append(launcher)
        shutil.copy2(STAGING/'payload'/'fusiondv.py',launcher)
        done.append(launcher)
        # Remove only root files we verified against uploaded SHA256.
        for src,_,_,_ in items:
            src.unlink()
    except Exception as exc:
        print(f"MIGRATION FAILED: {exc}", file=sys.stderr)
        # Restore backed-up files and remove new paths that did not exist.
        for p in to_backup:
            src_backup=backup/p.relative_to(ROOT)
            p.parent.mkdir(parents=True,exist_ok=True)
            shutil.copy2(src_backup,p)
        for p in created:
            if p.exists() and p not in to_backup: p.unlink()
        return 1
    print("MIGRATION COMPLETE. Backup:",backup)
    print("Your old root files were backed up before migration, not deleted permanently.")
    print("Next: python fusiondv.py doctor")
    print("Next: python fusiondv.py benchmark --trials 1 --budget 2 --policies fixed_on --fixed-prob 1.0")
    return 0

def main():
    p=argparse.ArgumentParser(description="FusionDV safe reorganization")
    p.add_argument("--plan",action="store_true",help="Preview only (default)")
    p.add_argument("--apply",action="store_true",help="Apply migration with backup")
    o=p.parse_args()
    if o.apply: return apply()
    items,problems=build_plan()
    print("PROJECT:",ROOT)
    print("PLAN (no files touched):")
    for src,dest,_,_ in items:
        print("  MOVE:",src.relative_to(ROOT),"->",dest.relative_to(ROOT))
    print("  CREATE/VERIFY: fusiondv.py")
    for error in problems:print("  BLOCKED:",error)
    print("Benchmark artifacts, histories, and environment remain untouched.")
    return 2 if problems else 0

if __name__=="__main__":
    sys.exit(main())
