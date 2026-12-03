from pathlib import Path
import sys, os, subprocess, hashlib, runpy, time, re
here=Path(__file__).resolve().parent
work=here.parent
old=runpy.run_path(str(work/'check-round2u.py'))
dest=here/'kernel'
dest.mkdir(exist_ok=True)
env=old['env'].copy()
env['LEAN_PATH']=str(dest)+os.pathsep+env['LEAN_PATH']
def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()
def go(m):
    p=here/(m+'.lean')
    dep=re.findall(r'^import (Round2v\w+)\s*$',p.read_text(encoding='utf8'),re.M)
    for d in dep:go(d)
    obj=dest/(m+'.olean');log=dest/(m+'.log')
    key=hashlib.sha256(''.join([digest(old['build']/'audit.log'),digest(p),*(digest(dest/(d+'.olean')) for d in dep)]).encode()).hexdigest()
    if obj.exists() and log.exists() and log.read_text(encoding='utf8').startswith(f'key={key} olean={digest(obj)} exit=0\n'):
        return
    now=time.monotonic()
    c=subprocess.run([old['base']['LEAN'],'-j','1','--root='+str(here),'-o',str(obj),str(p)],env=env,cwd=here,capture_output=True,encoding='utf8')
    msg=c.stdout+c.stderr
    if c.returncode or 'warning:' in msg:
        log.write_text(msg,encoding='utf8')
        print(msg.encode('ascii','backslashreplace').decode('ascii'),flush=True)
        sys.exit(1)
    log.write_text(f'key={key} olean={digest(obj)} exit=0\n'+msg,encoding='utf8')
    print(m,round(time.monotonic()-now,2),flush=True)
for m in sys.argv[1:]:go(m)
