from pathlib import Path
p = Path("outputs/Lean证明轮次与查重记录.md")
s = p.read_text(encoding="utf-8")
row = next(line for line in s.splitlines() if line.startswith("| 8（新鲜端与燃尽端线性化）"))
assert "8（燃尽端非线性左尾）" not in s
s = s.replace(row, row + "\n| 8（燃尽端非线性左尾） | 已对每个固定参数构造燃尽端的二维 Lipschitz 图。两个截面坐标唯一决定整条受限左尾，具有指数截断界。[主定理](./HopfSpec/HopfSpec/BurntTail.lean) | 已证半径为正。可用于实际匹配的半径数值、图的导数界及全线横截连接仍待认证。 | 给出一个基准参数处可核验的数值邻域与导数界，接入第 9 轮匹配。 |")
old = "[构建与公理审计](./HopfSpec-build.txt) · [完整 Lean 工程](./HopfSpec-Lean.zip)"
assert old in s[s.index("### 第 8 轮"):]
j = s.rindex(old)
s = s[:j] + "[第 8 轮前半段构建审计](./HopfSpec-round08a-build.txt)" + s[j+len(old):]
s += r"""

### 第 8 轮续　燃尽端二维局部不稳定集

对每个固定的 \(a\in[5/2,3]\)，令 \(F_a\) 为已冻结的四维剖面向量场，\(w_-\) 为燃尽平衡点。以 \(g_+>0>g_-\) 和 \(r_+>0>r_-\) 记气动块和物种块的两个空间特征值，取

\[
\eta_a=\tfrac12\min\{g_+,-g_-,r_+,-r_-\}.
\]

Lean 定理 `burnt_tail_graph` 给出可逆线性坐标变换 \(S_a\)、半径 \(R_a>0\) 和由 \(p\in\mathbb R^2,\;2\|p\|_\infty\le R_a\) 参数化的左半线解 \(W_p\)。写 \(X_p=S_a^{-1}(W_p-w_-)\)。在截面零点，\(X_p\) 的第一个与第三个分量等于 \(p_1,p_2\)。对每个 \(\xi\le0\)，有 \(W'_p=F_a(W_p)\) 且 \(\|X_p(\xi)\|_\infty\le R_a\)。任一在整个左半线留在同一球内、且具有相同截面投影的精确解，都与 \(W_p\) 在整个左半线相等。[模型定理与唯一性](./HopfSpec/HopfSpec/BurntTail.lean)

对每个 \(\xi\le0\) 及 \(L\ge0\)，有

\[
\|X_p(\xi)-X_q(\xi)\|_\infty\le2\|p-q\|_\infty,\qquad
\|W_p(-L)-w_-\|_\infty\le2\|S_a\|_{\infty\to\infty}\|p\|_\infty e^{-\eta_aL}.
\]

第一式说明截断面的其余两个分量由 \(p\) 唯一确定且按 Lipschitz 方式变化。第二式给出以端态近似远处剖面值的误差。截面坐标由两个实块分别构造，允许两块的同号特征值重合。证明用正比例缩放控制块间耦合，再用真实向量场在平衡点的连续可微性得到局部 Lipschitz 界。[坐标与耦合界](./HopfSpec/HopfSpec/BurntCoordinates.lean)

**与前人工作的关系。** Texier–Zumbrun 推论 1.8 对满足假设的有黏强爆震剖面族证明了两端的指数衰减，包含空间导数和一阶族参数导数。这里沿用其燃尽端分块结构，直接在本项目方程上构造左尾，不预设连接两端的完整剖面存在。半线积分算子在带指数权的路径球中具有至多 \(1/2\) 的收缩常数，直接调用 mathlib 的压缩映射不动点定理。对任意留在邻域内的轨道，另用无权估计证明唯一性，因此该唯一性无需先假设指数衰减。[原文推论 1.8](https://arxiv.org/pdf/0812.3582#page=8) · [固定版本的压缩映射定理](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/Mathlib/Topology/MetricSpace/Contracting.lean) · [半线积分与唯一性](./HopfSpec/HopfSpec/PerronKernel.lean) · [非线性存在性](./HopfSpec/HopfSpec/PerronGraph.lean) · [有界解的比较估计](./HopfSpec/HopfSpec/TailGraphComparison.lean)

**尚待认证。** 当前半径按参数逐点存在，尚缺一个可代入数值匹配的有理下界，以及局部图对截面坐标的导数界。物种分数等物理可容许条件仍需对选定的匹配轨道验证。全线异宿轨、横截性和时间 Hopf 分岔仍是后续命题。

**复核。** Lean 4.19.0 在空项目编译目录中重建了 30 个源码单元。314 个命名声明通过传递公理审计，仅使用 propext、Classical.choice、Quot.sound。构建无警告，项目源码无 sorry、admit 或自定义公理。已逐文件核验压缩包与源码哈希。与上轮相比，原数学模块仅公开了燃尽端三个已有定义或引理，原模型和最终命题的源码哈希相同。[本轮构建与公理审计](./HopfSpec-build.txt) · [完整 Lean 工程](./HopfSpec-Lean.zip)
"""
p.write_text(s, encoding="utf-8")
