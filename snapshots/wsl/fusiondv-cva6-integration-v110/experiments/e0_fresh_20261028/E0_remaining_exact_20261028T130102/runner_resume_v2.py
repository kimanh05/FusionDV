import os, sys, json, time, subprocess, signal, hashlib, re, csv, importlib.util, resource
from pathlib import Path
import yaml
C=Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0')
D=C/'verif/sim/dv'
E=Path('/home/kiman/fusiondv-cva6-integration-v110/experiments/e0_fresh_20261028')
O=E/('E0_remaining_resume_v2_'+time.strftime('%Y%m%dT%H%M%S')+'_'+str(os.getpid()))
O.mkdir()
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def save(p,x): p.write_text(json.dumps(x,indent=2,ensure_ascii=False))
spec=importlib.util.spec_from_file_location('bridge',C/'tests/round1e/cva6_verilator_bridge.py'); br=importlib.util.module_from_spec(spec);spec.loader.exec_module(br)
base=E/'E0_arch_atomic_replay_v1/e0_observed_plus_validated_arch.dat'
bins=br.read_covergroups(base); assert len(bins)==2275 and sum(v>0 for v in bins.values())==856
pins={str(base):sha(base)}
entries=[]
def load(p):
    pins[str(p)]=sha(p)
    for e in yaml.safe_load(p.read_text()):
        if 'import' in e: load(Path(e['import'].replace('<riscv_dv_root>',str(D))))
        else: entries.append(e)
load(D/'target/rv64imafdc/testlist.yaml')
done={'riscv_arithmetic_basic_test','riscv_non_compressed_instr_test','riscv_floating_point_arithmetic_test','riscv_no_fence_test','riscv_illegal_instr_test'}
remaining=[e for e in entries if e.get('iterations',1)>0 and e['test'] not in done]
assert len(entries)==25 and len(remaining)==18,(len(entries),len(remaining))
binary=C/'work-ver-cov/Variane_testharness'
pins[str(binary)]=sha(binary); pins[str(D/'run.py')]=sha(D/'run.py')
env=os.environ.copy();env.update(PATH='/home/kiman/riscv-tools/dvvenv/bin:/home/kiman/riscv-tools/install/bin:'+env['PATH'],RISCV_GCC='/usr/bin/riscv64-unknown-elf-gcc',RISCV_OBJCOPY='/usr/bin/riscv64-unknown-elf-objcopy',OMP_NUM_THREADS='1',OPENBLAS_NUM_THREADS='1')
save(O/'manifest.json',dict(pins=pins,entries=entries,scope='18 remaining classes; exact original options and iterations; no old Round1G data',baseline=856,pid=os.getpid(),limits='sequential, nice 10, CPU affinity two CPUs, 3GiB address space per child, generation 600s, compilation 180s, RTL 300s/500000 cycles; resume from original job index 16'))
print(str(O),flush=True)
rows=[]
def report():
    save(O/'inventory.json',rows)
    with (O/'inventory.csv').open('w',newline='') as f:
        fields=['test','iteration','seed','status','stage','rc','seconds','coverage_bins','validation','path']
        w=csv.DictWriter(f,fields,extrasaction='ignore');w.writeheader();w.writerows(rows)
    save(O/'coverage_delta.json',dict(baseline_before=856,baseline_after=856,merged=False,reason='No new coverage merged without functional validation and provenance review',attempts=len(rows)))
def limits():
    os.nice(10)
    allowed=sorted(os.sched_getaffinity(0));os.sched_setaffinity(0,allowed[:2])
    resource.setrlimit(resource.RLIMIT_AS,(3*1024**3,3*1024**3))
def cleanup_job(job_dir):
    # Some PyFlow generators create their own process groups.
    # Match only processes carrying this job's unique output path.
    marker = (str(job_dir) + '/').encode()

    for sig in (signal.SIGTERM, signal.SIGKILL):
        targets = []
        for proc in Path('/proc').iterdir():
            if not proc.name.isdigit():
                continue
            pid = int(proc.name)
            if pid in (os.getpid(), os.getppid()):
                continue
            try:
                cmdline = (proc/'cmdline').read_bytes()
            except (OSError, PermissionError):
                continue
            if marker in cmdline:
                targets.append(pid)

        for pid in targets:
            try:
                os.kill(pid, sig)
            except (ProcessLookupError, PermissionError):
                pass

        if sig == signal.SIGTERM and targets:
            time.sleep(1)

def run(cmd,cwd,log,timeout):
    with log.open('x') as f:
        p = subprocess.Popen(
            cmd, cwd=cwd, env=env,
            stdout=f, stderr=subprocess.STDOUT,
            start_new_session=True,
            preexec_fn=limits
        )
        try:
            return p.wait(timeout=timeout)
        except subprocess.TimeoutExpired:
            try:
                os.killpg(p.pid, signal.SIGTERM)
            except ProcessLookupError:
                pass
            try:
                p.wait(timeout=3)
            except subprocess.TimeoutExpired:
                try:
                    os.killpg(p.pid, signal.SIGKILL)
                except ProcessLookupError:
                    pass
                p.wait()
            return 124
        except BaseException:
            try:
                os.killpg(p.pid, signal.SIGKILL)
            except ProcessLookupError:
                pass
            p.wait()
            raise
        finally:
            cleanup_job(log.parent)
order=sorted(remaining,key=lambda e:(e['test'] in {'riscv_full_interrupt_test','riscv_sfence_exception_test','riscv_ebreak_debug_mode_test'},e['test']))
job_index=0
for e in order:
    name=e['test']
    for i in range(e.get('iterations',1)):
        current_index=job_index
        job_index+=1
        if current_index<16:
            continue
        if current_index==16:
            assert name=='riscv_machine_mode_rand_test' and i==1
        seed=202610280+current_index;out=O/(name+'_'+str(i));out.mkdir()
        row=dict(test=name,iteration=i,seed=seed,status='RUNNING',path=str(out),validation='NOT_RUN');rows.append(row);report();start=time.monotonic()
        try:
            if name in {'riscv_full_interrupt_test','riscv_sfence_exception_test','riscv_ebreak_debug_mode_test'}:
                row.update(status='UNSUPPORTED',stage='precheck',reason={'riscv_full_interrupt_test':'Native harness does not provide IRQ sequence required by sim_opts','riscv_sfence_exception_test':'PyFlow support_sfence=0; prior generated assembly lacked sfence.vma','riscv_ebreak_debug_mode_test':'Native harness does not implement UVM enable_debug_seq=1'}[name]);continue
            config=dict(e);config['iterations']=1
            testlist=out/'testlist.yaml';testlist.write_text(yaml.safe_dump([config],sort_keys=False))
            cmd=[sys.executable,str(D/'run.py'),'--target','rv64imafdc','--isa','rv64imafdc','--mabi','lp64d','--simulator','pyflow','--testlist',str(testlist),'--test',name,'--iterations','1','--seed',str(seed),'--output',str(out/'generated')]
            save(out/'commands.json',dict(generator=cmd+['--steps','gen'],compiler=cmd+['--steps','gcc_compile'],cwd=str(D),original_entry=e))
            row['stage']='generation';rc=run(cmd+['--steps','gen'],D,out/'generate.log',600);row['rc']=rc
            if rc: row['status']='TIMEOUT' if rc==124 else 'FAIL';continue
            row['stage']='compile';rc=run(cmd+['--steps','gcc_compile'],D,out/'compile.log',180);row['rc']=rc
            if rc: row['status']='TIMEOUT' if rc==124 else 'FAIL';continue
            elf=out/'generated/asm_test'/(name+'_0.o');assert elf.is_file();row['elf_sha256']=sha(elf)
            syms=subprocess.check_output(['riscv64-unknown-elf-nm',str(elf)],env=env,text=True)
            addr=re.findall(r'^([0-9a-fA-F]+)\s+\w\s+tohost$',syms,re.M);assert len(addr)==1
            rtl=out/'rtl';(rtl/'logs/round1b').mkdir(parents=True)
            command=[str(binary),'--max-cycles=500000',str(elf),'+tohost_addr=0x'+addr[0]]
            save(out/'rtl_command.json',dict(command=command,cwd=str(rtl),binary_sha256=pins[str(binary)]))
            row['stage']='RTL';rc=run(command,rtl,out/'rtl.log',300);row['rc']=rc
            log=(out/'rtl.log').read_text(errors='replace')
            row['status']='TIMEOUT' if rc==124 else ('RTL_COMPLETED_VALIDATION_PENDING' if rc==0 and '*** SUCCESS ***' in log else 'FAIL')
            cov=list(rtl.rglob('*.dat'));row['coverage_files']=[str(p) for p in cov]
            for p in cov:
                try:
                    b=br.read_covergroups(p);assert b.keys()==bins.keys();row['coverage_bins']=sum(v>0 for v in b.values());row['coverage_sha256']=sha(p)
                except Exception as ex: row['coverage_error']=str(ex)
            row['deviations']=sorted(set(re.findall(r'DEV_\d+[^\s,:;]*',log)))
        except Exception as ex:row.update(status='INFRA',error=repr(ex))
        finally:
            row['seconds']=round(time.monotonic()-start,2);save(out/'result.json',row);report();print(json.dumps(row),flush=True)
assert all(sha(Path(p))==v for p,v in pins.items())
save(O/'complete.json',dict(status='RESUMED_REMAINING_ITERATIONS_ASSESSED',counts={s:sum(r['status']==s for r in rows) for s in set(r['status'] for r in rows)},baseline=856,merged=False))
