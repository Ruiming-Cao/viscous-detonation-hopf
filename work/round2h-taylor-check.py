from pathlib import Path
import hashlib,os,subprocess,sys
w=Path(__file__).resolve().parent
root=w.parent
f=Path('E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal')
out=w/'round2h-taylor-build'
out.mkdir(exist_ok=True)
env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[out,w/'round2g-kernel-d8mf7vja',w/'round2f-kernel-p2t3n512',w/'round2e-gain-build',w/'round2d-kernel-vs3_mtoo',w/'center-certificate-build',w/'hopf-verified-wt6w3kpx',w/'reuse-lib',*sorted((f/'.lake/packages').glob('*/.lake/build/lib/lean'))])))
for n in sys.argv[1:]:
 p=root/'outputs'/(n+'.lean')
 r=subprocess.run([f/'tooling/lean-4.19.0-windows/bin/lean.exe','-j','1','--root=outputs','-o',out/(n+'.olean'),p],encoding='utf8',capture_output=True,env=env,cwd=root)
 text=f'{n}.lean sha256={hashlib.sha256(p.read_bytes()).hexdigest()} exit={r.returncode}\n'+r.stdout+r.stderr
 (out/(n+'.log')).write_text(text,encoding='utf8')
 print(text)
 if r.returncode or any(b in text for b in ['warning:','sorryAx','ofReduceBool','Lean.trustCompiler']):sys.exit(1)
