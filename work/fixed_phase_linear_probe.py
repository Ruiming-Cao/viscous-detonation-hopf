"""Floating conditioning diagnostic at the fixed phase of the archived 9a candidate."""
from hashlib import sha256
from io import BytesIO
from pathlib import Path
import sys
from zipfile import ZipFile

import numpy as np
from scipy.interpolate import PPoly
from scipy.linalg import expm, null_space

import phase_candidate as model


def candidate():
    path = Path(__file__).resolve().parent.parent / "outputs/HopfSpec-round09a-candidate.zip"
    with ZipFile(path) as archive:
        raw = archive.read("base-phase-collocation.npz")
    assert sha256(raw).hexdigest() == "d959402efea9d916cc038723447b48b287bd1041a75126af5f7e1a63d2c42018"
    with np.load(BytesIO(raw)) as data:
        assert (float(data["L"]), float(data["R"])) == (200, 1)
        pp = PPoly(data["coefficients"], data["mesh"], extrapolate=False)
    def state(x):
        return pp(1+x/200)[:4]+model.base if x <= 0 else pp(x)[4:]
    assert np.linalg.norm(state(0)-pp(0)[4:], np.inf) < 1e-14
    return state


def jacobian(w):
    v, e, z, j = w
    g, p, q, nu = model.g, model.P, model.q, model.nu
    energy = (v-1)**2/2-(e-model.ef)-p*(v-1)-q*(z+j-1)
    gap = e-model.ti
    phi = np.exp(-model.a/gap) if gap > 0 else 0.
    dphi = phi*model.a/gap**2 if gap > 0 else 0.
    return np.array([
        [(1-2*v+p)/nu, -g/nu, 0, 0],
        [(energy+v*(v-1-p))/nu, -v/nu, -v*q/nu, -v*q/nu],
        [2*v*j/nu, 0, 0, v*v/nu],
        [-2*v*j/nu, model.k*dphi*z, model.k*phi, -v*v/nu],
    ])


def transported_basis(state, start, stop, basis, steps_per_unit):
    n = int(abs(stop-start)*steps_per_unit)
    h = (stop-start)/n
    for i in range(n):
        x = start+(i+0.5)*h
        basis = np.linalg.qr(expm(h*jacobian(state(x))) @ basis, mode="reduced")[0]
    return basis


def main():
    state = candidate()
    assert np.linalg.norm(jacobian(model.base)-model.J, np.inf) < 1e-12
    w = state(0)
    eye = np.eye(4)
    differences = np.column_stack([
        ((model.field((w+1e-6*v)[:, None])-model.field((w-1e-6*v)[:, None]))/(2e-6)).ravel()
        for v in eye])
    assert np.linalg.norm(differences-jacobian(w), np.inf) < 1e-7
    left = null_space(model.left_negative)
    right = null_space(np.array([[0., 0., 1., 1.]]))
    speed = model.field(w[:, None]).ravel()
    print("candidate phase slope", speed[0])
    for resolution in (16, 32, 64, 128):
        u = transported_basis(state, -184, 0, left, resolution)
        s = transported_basis(state, 1, 0, right, resolution)
        matrix = np.block([[u, -s], [u[[0], :], np.zeros((1, 3))]])
        singular = np.linalg.svd(matrix, compute_uv=False)
        print(f"steps_per_unit={resolution:3d} sigma_min={singular[-1]:.9g} "
              f"sigma_max={singular[0]:.9g} inverse_2norm={1/singular[-1]:.9g}")
    if "--matrices" in sys.argv:
        for array in (matrix, np.linalg.inv(matrix)):
            print(np.rint(array*100000).astype(int).tolist())


if __name__ == "__main__":
    main()
