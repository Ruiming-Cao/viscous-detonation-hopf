"""Run disjoint 487–504 table audit targets with a bounded process count and a private-memory limit."""
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
import ctypes as c
from hashlib import sha256
from pathlib import Path
import subprocess
import sys
import time
W=Path(__file__).resolve().parent
ROOT=W.parent
BUILD=W/'round2m-kernel'
K=c.WinDLL('kernel32', use_last_error=True)
def free_ram():
    v=c.create_string_buffer(64)
    c.c_ulong.from_buffer(v).value=64
    assert K.GlobalMemoryStatusEx(c.byref(v))
    return c.c_uint64.from_buffer(v,16).value
def checked(name):
    log=BUILD/(name+'.log')
    src=ROOT/'outputs'/(name+'.lean')
    return (BUILD/(name+'.olean')).exists() and log.is_file() and log.read_text(encoding='utf8').startswith(
        f'{name}.lean sha256={sha256(src.read_bytes()).hexdigest()} exit=0\n')
def verify(name):
    run=subprocess.run([sys.executable,str(W/'check-round2m.py'),'--modules',name],cwd=ROOT,capture_output=True,encoding='utf8')
    if run.returncode:raise ValueError(name+': '+run.stdout+run.stderr)
    print(name, 'OK', flush=True)
def main():
    job=K.CreateJobObjectW(None,None)
    entry=c.create_string_buffer(144)
    c.c_ulong.from_buffer(entry,16).value=0x100
    c.c_size_t.from_buffer(entry,112).value=2400*1024**2
    assert K.SetInformationJobObject(job,9,entry,len(entry)),c.get_last_error()
    assert K.AssignProcessToJobObject(job,c.c_void_p(-1)),c.get_last_error()
    # Existing workers passed by PID have already had their dispatchers stopped.
    for pid in map(int,sys.argv[1:]):
        handle=K.OpenProcess(0x00100000,False,pid)
        if handle:
            while K.WaitForSingleObject(handle,15000)==258:pass
            K.CloseHandle(handle)
    queue=[f'Round2mRow{i}S{s}B{b}' for i in range(18) for s in range(8) for b in range(2)
           if not checked(f'Round2mRow{i}S{s}B{b}')]
    first=[f'Round2mRow0S{s}B{b}' for s in range(8) for b in range(2)]
    first_queued=checked('Round2mFirstChecks')
    active=set()
    with ThreadPoolExecutor(max_workers=5) as pool:
        while queue or active or not first_queued:
            if (W/'round2m-tables.stop').is_file():
                print('Checkpoint requested. Finishing active modules.',flush=True)
                for item in active:item.result()
                return
            if not first_queued and all(checked(name) for name in first):
                queue.insert(0,'Round2mFirstChecks')
                first_queued=True
            while len(active)<5 and queue and free_ram()>=8*1024**3:
                active.add(pool.submit(verify,queue.pop(0)))
            if active:
                done,active=wait(active,timeout=20,return_when=FIRST_COMPLETED)
                for item in done:item.result()
            else:
                time.sleep(10)
    verify('Round2mChecks')
if __name__=='__main__': main()
