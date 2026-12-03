from fractions import Fraction
from hashlib import sha256
from io import BytesIO
from pathlib import Path
from zipfile import ZipFile
import numpy as np
from scipy.interpolate import PPoly
import phase_candidate as model

work = Path(__file__).resolve().parent
with ZipFile(work.parent / "outputs/HopfSpec-round09a-candidate.zip") as archive:
    assert archive.testzip() is None
    for name in ("phase_candidate.py", "base-phase-collocation.npz"):
        assert archive.read(name) == (work / name).read_bytes()
    data = archive.read("base-phase-collocation.npz")
with np.load(BytesIO(data)) as stored:
    knots, coef = stored["mesh"], stored["coefficients"]
    assert float(stored["L"]) == 200 and float(stored["R"]) == 1
    assert np.all(np.diff(knots) > 0) and knots[0] == 0 and knots[-1] == 1
    x = Fraction(16, 200)
    h = PPoly(coef, knots)(float(x))[:4]
    print("archived physical increment", h)
    J, gp, gn, rp, rn, m = model.J, model.gp, model.gn, model.rp, model.rn, model.m
    pg = (J[0,1]*h[1]-(gn-J[0,0])*h[0]) / (J[0,1]*(gp-gn))
    pr = (m*h[3]-rn*h[2]) / (1.e-6*m*(rp-rn))
    center = (Fraction(225503, 10**39), Fraction(734926, 10**32))
    assert (Fraction(float(pg)), Fraction(float(pr))) == (
        Fraction(5273168243233253, 2**164), Fraction(2560843570307185, 2**138))
    delta = max(abs(Fraction(float(v))-c) for v,c in zip((pg,pr),center))
    assert delta < Fraction(1,10**33)
    print("floating archived projection", repr(float(pg)), repr(float(pr)))
    print("center discrepancy of rounded floating projection", float(delta))
    print("sha256 of input", sha256(data).hexdigest())
