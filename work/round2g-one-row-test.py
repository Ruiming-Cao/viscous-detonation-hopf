import runpy,os,subprocess,sys
from pathlib import Path
d=runpy.run_path('work/check-round2g.py')
W=d['WORK'];B=W/'round2g-kernel-d8mf7vja';F=d['FORMAL']
env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[B,W/'round2f-kernel-p2t3n512',W/'round2e-gain-build',W/'round2d-kernel-vs3_mtoo',W/'center-certificate-build',W/'hopf-verified-wt6w3kpx',W/'reuse-lib',*sorted((F/'.lake/packages').glob('*/.lake/build/lib/lean'))])))
src='import QuadraticDirectData\nopen HopfSpec.QuadraticDirect\nset_option maxRecDepth 32768\nset_option maxHeartbeats 0\nexample : rowOK 0 = true := by decide +kernel\n'
import ctypes as c
k=c.WinDLL('kernel32',use_last_error=True)
job=k.CreateJobObjectW(None,None)
info=c.create_string_buffer(144)
c.c_ulong.from_buffer(info,16).value=0x100
c.c_size_t.from_buffer(info,112).value=2000*1024**2
assert k.SetInformationJobObject(job,9,info,len(info)),c.get_last_error()
src=src.replace('rowOK 0 = true',sys.argv[1]) if len(sys.argv)>1 else src
r=subprocess.Popen([d['LEAN'],'-j','1','--stdin'],stdin=subprocess.PIPE,encoding='utf8',env=env,cwd=d['ROOT'])
assert k.AssignProcessToJobObject(job,int(r._handle)),c.get_last_error()
r.communicate(src)
sys.exit(r.returncode)
