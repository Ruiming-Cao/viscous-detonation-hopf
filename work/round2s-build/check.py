from pathlib import Path
import os,runpy,subprocess,sys,hashlib
d=Path(__file__).resolve().parent
w=d.parent
tail=runpy.run_path(str(w/'run-remaining-tail.py'))
env=tail['environment']()
env['LEAN_PATH']=os.pathsep.join(map(str,[d,w/'round2r-kernel',w/'round2q-row-kernel',w/'round2q-kernel',w/'round2p-kernel',env['LEAN_PATH']]))
source=d/(sys.argv[1]+'.lean')
pr=subprocess.run([tail['BASE']['LEAN'],'-j','1','--root='+str(d),'-o',source.with_suffix('.olean'),source],env=env,cwd=d,capture_output=True,encoding='utf8')
body=pr.stdout+pr.stderr
source.with_suffix('.log').write_text(f'{source.name} sha256={hashlib.sha256(source.read_bytes()).hexdigest()} exit={pr.returncode}\n'+body,encoding='utf8')
if pr.returncode:print(body.encode('ascii','backslashreplace').decode());sys.exit(pr.returncode)
tail['BASE']['validate'](body)
print(source.stem,'passed')
