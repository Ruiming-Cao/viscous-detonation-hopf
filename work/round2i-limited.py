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
first,last=map(int,sys.argv[1:3])
for i in range(first,last):
    for b in range(int(sys.argv[3]),int(sys.argv[4])):
        name=f"Round2iRow{i:02}B{b}"
        res=subprocess.run([sys.executable,'work/check-round2i.py','--modules',name])
        if res.returncode:sys.exit(res.returncode)

