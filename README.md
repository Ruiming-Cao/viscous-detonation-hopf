# 一维有黏爆震的纵向 Hopf 分岔：Lean 证明工程

本工程研究一维有黏强爆震波的稳态基波、首次纵向 Hopf 分岔、非线性饱和和周期波的长期轨道稳定性。最近完成的内核审计是 **2ac**。真实有限段解流的参数正则性已经证明。指定物理波族的 `FinalStatement` 仍是待证命题，`ClosedRealization` 是另一个量词较弱的存在性目标。[数学问题](outputs/纵向脉动爆震的非线性饱和与稳定性.md) · [定义与量词核对](outputs/最终命题逐项核对.md) · [Lean 声明](outputs/HopfSpec/HopfSpec/Statement.lean)

**English summary.** This repository contains partial, kernel-checked results toward a longitudinal Hopf bifurcation for a fixed viscous detonation model. The finite-segment flow is jointly strictly differentiable in the parameter and inlet state. The full profile-family, Hopf, saturation, and orbital-stability claims remain open in this development.

[GitHub 仓库](https://github.com/Ruiming-Cao/viscous-detonation-hopf) · [同一账号的独立 ZND 项目](https://github.com/Ruiming-Cao/znd-phase-stability)

## 已有结果及适用条件

| 对象 | 已通过的结论 | 使用时须满足的条件 |
|---|---|---|
| 模型和剖面 | 冻结方程、端态、速度与波前标记。已有冷区、点火阈值、热区、燃尽端及远场坐标的逐项估计。 | 核对具体定理的参数范围和坐标；原始 0–40 轮验收表及逐轮结果见[证据记录](outputs/Lean证明轮次与查重记录.md)。 |
| 基准匹配问题 | 164 份末段前缀证书已合并；2,708 行冻结矩阵采用逐行证书。行和界成立时可得基准匹配解、节点导数可逆和指定物理稳态剖面。 | 仍需整表覆盖。最终基准接口对除 0、1、677、2706 外的行要求绝对行和 ≤ 1/25。[基准定理](outputs/Round2yPhysical.lean) |
| 全线物理界 | 连接两个指定端态的真实轨道可提升为原 PDE 的稳态剖面；基准定理给出正比容、内能下界 1/20、物种范围和单调性、指定标记及波速 1。 | 查看证明中实际使用的连接轨道或冻结行假设。[物理界与提升](outputs/Round2yPhysical.lean) |
| 2z–2aa 参数与匹配 | 真实向量场在正参数、正比容处联合光滑，覆盖点火阈值。已组装远场图、676 段跳量、相位与冷端条件的严格导数，得到条件性局部唯一分支。 | 局部反函数接口需要真实匹配零点和相应导数。[2z](outputs/Round2zPhysical.lean) · [2aa](outputs/Round2aaPhysical.lean) |
| 2ab 燃尽端 | 雅可比唯一确定带符号的模态坐标；坐标变换对参数、状态联合光滑。整个目标区间上可选择真实远场轨道；允许标签处的轨道取值唯一。基准附近空间谱根有已证间隔。 | 跨参数选择所得非线性远场图的联合严格导数仍待证明。[模态与分支](outputs/Round2abPhysical.lean) · [远场选择及唯一性](work/round2ab-cert/Round2abTailFamily.lean) |
| 2ac 有限段 | 对闭单位节点球内所有 676 个入口，整段真实正比容解在邻近参数和初值下存在；每个时刻的解都联合严格可微。方向导数满足原方程的变分方程。 | 此项独立于剩余矩阵行。接上真实有限段的匹配分支仍依赖冻结行和远场图导数。[网格与分支](outputs/Round2acPhysical.lean) · [变分方程](work/round2ac-theory/Round2acQuarterVariation.lean) |

各轮的中间引理、反例检查、数据来源、引用和验收命令按日期与轮号保存在[逐轮任务与证据记录](outputs/Lean证明轮次与查重记录.md)。例如 2ac 的 12 个模块和 30 条公开声明均通过传递公理核查，审计所得公理属于 `propext`、`Classical.choice`、`Quot.sound`。公理报告与定理前提须分别核对。[审计查询](work/round2ac-kernel/Audit.lean) · [审计原件](work/round2ac-kernel/audit.log)

## 接手顺序

1. **矩阵证书可以独立推进。** 本次发布截点为常规行 0–749，另有第 2706 行；第 677 行已经包含在常规范围内。需将其余行导入组覆盖定理，再实例化基准定理。本地后台队列和 GitHub 快照分别管理。先核对已有行源码及记录，避免重复调度。[覆盖定理](work/round2u-cert/Round2uAssembly.lean) · [调度器](work/run-round2u-rows.py)
2. **数学证明优先从 2ad 接续。** 在基准参数两侧证明真实燃尽端模态图 `(a,p) ↦ X a 0 p` 于实际入口标签处联合严格可微，且基准切片等于已认证的图。可从参数化 Lyapunov–Perron 固定点出发，控制参数和标签同时变化的增量。2ad 当前只有开工记录。验收应将实际图的导数交给 `base_branch_with_actual_quarters`。[待消去的精确前提](outputs/Round2acPhysical.lean) · [原固定参数构造](outputs/HopfSpec/HopfSpec/PerronGraph.lean)
3. **从局部基波到整个参数区间。** 接回两端真实尾部，在重叠邻域核对唯一性，覆盖 [2.5,3]，并证明波前标记、物理界和族的正则性。
4. **从基波到最终结论。** 证明首次谱穿越与排除其余失稳根，构造周期分支和有理饱和系数界，验证波前速度振幅律、周期支的局部唯一性及长期轨道稳定性。最终须在同一指定波族和原范数下组装并审计。

## 从源码核验

使用 Python 3.10+、Elan/Lake 和项目固定的 Lean 4.19.0。mathlib 固定到 `c44e0c8ee63ca166450922a373c7409c5d26b00b`。从仓库根目录运行：

```sh
python tools/rebuild.py --plan
cd outputs/HopfSpec
lake exe cache get
lake env python ../../tools/rebuild.py HopfSpec.Statement
lake env python ../../tools/rebuild.py
```

第一条检查本地导入图和源码引用的打包数据。带模块名的命令只编译该目标及其依赖；最后一条编译 2ac 全部依赖并逐项检查 30 个公理报告。完整导入图有 10,409 个工程模块。首次构建包括大量历史证书；工具使用 `.proof-build/` 保存可恢复的本地缓存。可把新增证明放入 `work/` 的新子目录，使用唯一模块名，然后在上述 Lake 环境中把模块名传给脚本。

原工作树的验收入口为 `python work/check-round2ac.py --audit`。它会核对上游编译件和审计摘要，并使用原机的依赖目录。发布保留证明源码、证书输入和历史审计，编译缓存由接收方生成。本次重放原入口所得 2ac 审计 SHA-256 为 `54aceb500fe218dc15a703074ccf0ba645f16fc610070f1086d3dca3d760b2f6`。每轮开始先读 [AGENTS.md](AGENTS.md) 和最新证据；结束时记录定理名、命令、审计及剩余前提。

**发布核验范围。** 已对发布副本运行导入图及证书文件检查，并从源码重编 `HopfSpec.Statement` 及其三个项目依赖。完整 2ac 公理重放使用原工作树已核验的上游缓存；发布副本的全部 10,409 个模块尚未从零重编。
