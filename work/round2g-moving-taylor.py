"""Recompute every moving-center IVP and variational matrix to xi=0 in binary128."""
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from pathlib import Path
import importlib.util
import json
import os
import shutil
import subprocess
import tempfile

for name in ("OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS", "OMP_NUM_THREADS"):
    os.environ[name] = "1"
import mpmath as mp
import numpy as np

WORK = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("burnt", WORK / "round2b-redteam.py")
burnt = importlib.util.module_from_spec(spec)
spec.loader.exec_module(burnt)


def parameters():
    def values(dps):
        with mp.workdps(dps):
            _, v, t, k, *_ = burnt.reference()
            return [mp.nstr(x, 52) for x in (v,t,k)]
    fine = values(90)
    if values(65) != fine:
        raise ArithmeticError("calibration did not agree at 52 digits")
    return fine


def run():
    pins = dict(A="c48788817adad63fac4e6f1ab71f43b1415eb750318f7ddc792582ffcf6aa0ad",
                radii="2f52d6b73e3021d7452b3889ca4ab8604f432d9bb21908809046f7303d1bafbf",
                centers="603a6e7bace502c2ca03f4a6b3ff6a9343212f3a53c3f9faa38065a0e38bb47a",
                blocks="6349b4ac5a5ee1740e0fd931f447f900956d1c876f5b6e6c70dac4f6f519fdff")
    data = {k: WORK / f"round2{'d' if k in ('A','radii') else 'f'}-{k}.f64le" for k in pins}
    for name, path in data.items():
        if sha256(path.read_bytes()).hexdigest() != pins[name]:
            raise ValueError(path)
    frozen = np.fromfile(data["A"], dtype="<f8").reshape(2708,2708)
    rows = frozen[:,1666:2690].reshape(2708,256,4)
    weights = np.fromfile(data["radii"], dtype="<f8")
    out = np.repeat(weights,4)
    def evaluate(arr):
        jump, diff = arr[:,:4], arr[:,4:].reshape(256,4,4)
        columns = np.einsum("qsk,skj->qsj",rows,diff)
        signed = np.abs(rows.reshape(2708,-1)@jump.ravel())/out
        abssum = np.einsum("qsk,sk->q",np.abs(rows),np.abs(jump))/out
        jac = np.einsum("qsk,s->q",np.abs(columns),weights[416:672])/out
        return {key:{"row":int(np.argmax(x)),"maximum":float(np.max(x))}
                for key,x in (("weighted_signed_center",signed),("weighted_absolute_center",abssum),
                              ("weighted_center_derivative_defect",jac))}
    mp.mp.dps = 55
    if os.name == "nt":
        import ctypes
        ctypes.windll.kernel32.SetErrorMode(0x8003)
    coeff = parameters()
    compiler = shutil.which("g++")
    with tempfile.TemporaryDirectory(dir=WORK, prefix="quad-replay-") as temp:
        exe = Path(temp)/"moving-taylor.exe"
        subprocess.run([compiler, "-O2", "-static", "-std=gnu++17", WORK/"round2g-moving-taylor.cpp",
                        "-lquadmath", "-o", exe],check=True)
        def integration(settings):
            steps,degree=settings
            ret = subprocess.run([exe,data["centers"],data["blocks"],*coeff,str(steps),str(degree)],
                                 check=True,capture_output=True)
            result = np.loadtxt(ret.stdout.splitlines(), dtype=str)
            if result.shape != (256,21) or not np.array_equal(result[:,0].astype(int),np.arange(416,672)):
                raise RuntimeError("missing or repeated shooting rows")
            return np.array([[mp.mpf(x) for x in row] for row in result[:,1:]], dtype=object)
        settings=[(4,20),(8,26),(12,30)]
        with ThreadPoolExecutor(max_workers=3) as pool:
            values=list(pool.map(integration,settings))
    report=dict(inputs=pins, interval=[-64,0], absolute_arcs=[416,671],
                parameter_decimals=coeff,precision="binary128, independent 256 local IVPs",
                caveat="Numerical convergence at the center; no interval or whole-box derivative certificate.",
                integrations={f"{s}x{n}":evaluate(v.astype(float)) for (s,n),v in zip(settings,values)},
                differences={f"{s}x{n}_minus_finest":evaluate((v-values[-1]).astype(float))
                             for (s,n),v in zip(settings[:-1],values[:-1])})
    dest=WORK/"round2g-moving-taylor.json"
    dest.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(json.dumps(report,indent=2))


if __name__=="__main__":
    run()
