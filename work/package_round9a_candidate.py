"""Validate the saved floating collocation representation before packaging."""
import json
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
import numpy as np
from scipy.interpolate import PPoly
import phase_candidate as model

work=Path(__file__).resolve().parent
out=work.parent/"outputs"
archive=out/"HopfSpec-round09a-candidate.zip"
data=json.loads((work/"base-phase-candidate.json").read_text())
record=data["records"][-1]
with np.load(work/"base-phase-collocation.npz") as stored:
    mesh=stored["mesh"]
    coef=stored["coefficients"]
    L,R=float(stored["L"]),float(stored["R"])
assert (L,R)==(200.,1.) and np.all(np.diff(mesh)>0)
assert mesh[0]==0 and mesh[-1]==1 and coef.shape==(4,len(mesh)-1,8)
pp=PPoly(coef,mesh)
start,end=pp(0),pp(1)
state=start[4:]
np.testing.assert_allclose(state,record["phase_state"],atol=1e-13,rtol=0)
np.testing.assert_allclose(end[:4]+model.base,state,atol=5e-15,rtol=0)
assert max(abs(model.bc(start,end)))<1e-13
x=-4.e-5
entry=pp(1+x/L)[:4]+model.base
assert list(np.rint(entry*1e6).astype(int))==[627865,298006,934209,65790]
assert max(abs(np.array(record["cutoff_free_coordinates"])))<1.e-28
assert record["right_tail_energy"]<(1/2000)**2
# Check the continuous cubic away from nodes at independent off-collocation locations.
t=np.concatenate([mesh[:-1]+v*np.diff(mesh) for v in (.19,.41,.79)])
y=pp(t).T
dy=pp.derivative()(t).T
defect=np.vstack([dy[:4]/L-model.centered(y[:4]),dy[4:]/R-model.field(y[4:])])
sampled=float(np.max(abs(defect)))
assert sampled<1.e-6 and np.all(np.isfinite(defect))
notes=f"""# 第 9a 轮浮点候选

基准参数 a=5/2。phase_candidate.py 按冻结的剖面方程计算标定积分和左右配点解。运行需要 Python、NumPy 和 SciPy。本次使用 NumPy 2.3.5 和 SciPy 1.16.3。在一个工作目录解压后运行 python phase_candidate.py 即可重建 JSON 与 NPZ。工具链版本、网格和容差的变化可影响舍入结果。

NPZ 中 mesh 是 [0,1] 上的共同网格，coefficients 是 SciPy PPoly 的分段三次幂系数。将 PPoly(coefficients, mesh) 在参数 t 处的前四个分量加上燃尽平衡点，得到物理坐标 ξ=L(t−1) 上的左半段。后四个分量给出 ξ=Rt 上的右半段。状态顺序为比容、内能、燃料分数和扩散通量。JSON 记录每次求解的网格规模、截断长度、截面状态和求解器误差指标。

最终 L=200，R=1，相位标记位于 ξ=0。Lean 的有限区间平移为 [0,201]，相位时刻为 200。左截断边界使用线性不稳定子空间，右截断边界使用 z+j=1。左端采用相对燃尽平衡点的状态增量，避免直接相减损失精度。

从存储的多项式在 ξ=−0.00004 取值，并舍入到百万分之一，得到 Lean 中的 baseEntryPoint。每个网格区间另取三个非配点抽检，多项式在物理坐标下的向量场缺陷最大抽检值为 {sampled:.6e}。这些是浮点近似及有限抽检结果。匹配中心的严格残量、雅可比区间和全线横截交点均待认证。
"""
with ZipFile(archive,"w",compression=ZIP_DEFLATED) as z:
    z.writestr("README.md",notes)
    for name in ("phase_candidate.py","base-phase-candidate.json","base-phase-collocation.npz"):
        z.write(work/name,name)
with ZipFile(archive) as z:
    assert z.testzip() is None
    for name in ("phase_candidate.py","base-phase-candidate.json","base-phase-collocation.npz"):
        assert z.read(name)==(work/name).read_bytes()
print("Candidate archive verified. Rounded entry", np.rint(entry*1.e6).astype(int))
print("Maximum sampled physical field defect:",sampled)
