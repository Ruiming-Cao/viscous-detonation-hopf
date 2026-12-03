"""Serial restartable replay of 2708 signed terminal center bounds, against the canonical 2q cache."""
from pathlib import Path
import os,re,subprocess,sys,hashlib,runpy,time
work=Path(__file__).resolve().parent
data=work/'round2q-row-proofs'
build=work/'round2q-row-kernel'
main=work/'round2q-kernel'
build.mkdir(exist_ok=True)
previous=runpy.run_path(str(work/'check-round2h.py'))
lean=previous['LEAN']
formal=previous['FORMAL']
env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[build,main,*[work/f'round{r}-kernel' for r in ('2p','2o','2n','2m','2l','2k','2j','2i','2h')],previous['OLD'],work/'round2f-kernel-p2t3n512',work/'round2e-gain-build',work/'round2d-kernel-vs3_mtoo',work/'center-certificate-build',work/'hopf-verified-wt6w3kpx',work/'reuse-lib',*sorted((formal/'.lake/packages').glob('*/.lake/build/lib/lean'))])))
validate=previous['prior']['validate']
subprocess.run([sys.executable,str(work/'check-round2q.py'),'--modules','Round2qDataRows42'],check=True)
base=hashlib.sha256(b''.join((main/(n+'.log')).read_bytes() for n in ['Round2qDataCore','Round2qDataSample','Round2qDataLastRow','Round2qRecenter','Round2qDataRows42'])).hexdigest()
rows=sorted(data.glob('Round2qDataRows*.lean'))
paths=[rows[0],data/'Round2rRowPair.lean',*rows[1:],data/'Round2qDataAll.lean']
if '--pair-only' in sys.argv:
    paths=paths[:2]
(build/'replay.pid').write_text(str(os.getpid())+'\n')
for path in paths:
    name=path.stem
    fingerprint=hashlib.sha256(path.read_bytes()).hexdigest()
    head=f'{name}.lean sha256={fingerprint} exit=0\nprerequisites={base}\n'
    log=build/(name+'.log'); artifact=build/(name+'.olean')
    if artifact.exists() and log.is_file() and log.read_text(encoding='utf8').startswith(head) and (name!='Round2qDataAll' or all((build/(p.stem+'.olean')).stat().st_mtime_ns<=artifact.stat().st_mtime_ns for p in paths[:-1])):continue
    start=time.perf_counter()
    proc=subprocess.run([lean,'-j','1','--root='+str(data),'-o',artifact,path],env=env,capture_output=True,encoding='utf8')
    body=proc.stdout+proc.stderr
    log.write_text((head if proc.returncode==0 else head.replace('exit=0',f'exit={proc.returncode}'))+body,encoding='utf8')
    if proc.returncode or hashlib.sha256(path.read_bytes()).hexdigest()!=fingerprint:raise RuntimeError(str(log))
    validate(body)
    print(name,round(time.perf_counter()-start,1),flush=True)
print('pair 00+42 import verified' if '--pair-only' in sys.argv else 'all_center 2708 / 2708',flush=True)
