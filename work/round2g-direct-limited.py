"""Run the standard audit sequentially with a per-process 2400 MiB memory ceiling."""
from pathlib import Path
import ctypes as c
import subprocess
import sys
k=c.WinDLL('kernel32',use_last_error=True)
job=k.CreateJobObjectW(None,None)
info=c.create_string_buffer(144)
c.c_ulong.from_buffer(info,16).value=0x100
c.c_size_t.from_buffer(info,112).value=2400*1024**2
assert k.SetInformationJobObject(job,9,info,len(info)),c.get_last_error()
assert k.AssignProcessToJobObject(job,c.c_void_p(-1)),c.get_last_error()
groups=range(8) if len(sys.argv)==1 else range(int(sys.argv[1]),int(sys.argv[2]))
for module in [*(f'QuadraticDirectPart{g}_{w:02}' for g in groups for w in range(11)), *(f'QuadraticDirectRows{i}' for i in groups), *(['QuadraticDirectResult'] if len(sys.argv)==1 else [])]:
    p=subprocess.run([sys.executable,'work/check-round2g.py','--jobs','1','--resume','work/round2g-kernel-d8mf7vja','--modules',module])
    if p.returncode:
        sys.exit(p.returncode)
