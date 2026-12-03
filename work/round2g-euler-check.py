"""Generate the finite kernel checks and compile selected modules in one 1.8 GB process."""
from pathlib import Path
import ctypes,hashlib,os,re,runpy,subprocess,sys
d=runpy.run_path(str(Path(__file__).with_name("check-round2g.py")))
w=d["WORK"]; b=w/"round2g-kernel-d8mf7vja"; f=d["FORMAL"]
env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[b,w/"round2f-kernel-p2t3n512",
    w/"round2e-gain-build",w/"round2d-kernel-vs3_mtoo",w/"center-certificate-build",
    w/"hopf-verified-wt6w3kpx",w/"reuse-lib",*sorted((f/".lake/packages").glob("*/.lake/build/lib/lean"))])))
for module in sys.argv[1:]:
    src=d["OUT"]/(module+".lean")
    sourcehash=hashlib.sha256(src.read_bytes()).hexdigest()
    imports=re.findall(r"^import (\w+)\s*$",src.read_text("utf8"),re.M)
    stamps={p:p.stat().st_mtime_ns for dep in imports if (p:=b/(dep+".olean")).exists()}
    with (w/(module+".log")).open("wb") as l:
        win=ctypes.WinDLL("kernel32",use_last_error=True)
        job=win.CreateJobObjectW(None,None)
        info=ctypes.create_string_buffer(144)
        ctypes.c_ulong.from_buffer(info,16).value=0x100
        ctypes.c_size_t.from_buffer(info,112).value=2000*1024**2
        assert win.SetInformationJobObject(job,9,info,len(info))
        result=subprocess.Popen([d["LEAN"],"-j","1","-o",b/(module+".olean"),
                                 d["OUT"]/(module+".lean")],env=env,stdout=l,stderr=l)
        assert win.AssignProcessToJobObject(job,int(result._handle)),ctypes.get_last_error()
        result.wait()
    print(module,result.returncode,flush=True)
    if result.returncode: sys.exit(1)
    assert sourcehash==hashlib.sha256(src.read_bytes()).hexdigest()
    assert all(p.stat().st_mtime_ns==stamp for p,stamp in stamps.items())
    out=(w/(module+".log")).read_text("utf8")
    d["validate"](out)
    (b/(module+".log")).write_text(f"{module}.lean sha256={sourcehash} exit=0\n"+out,encoding="utf8")
