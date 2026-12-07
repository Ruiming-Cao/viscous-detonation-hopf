# Longitudinal Hopf bifurcation of one-dimensional viscous detonations

This repository contains Lean proofs about steady profiles and longitudinal pulsations in a fixed one-dimensional viscous detonation model. The target theorem for the specified physical wave family is [`FinalStatement`](outputs/HopfSpec/HopfSpec/Statement.lean). It remains open. The same file defines `ClosedRealization`, a weaker existence claim.

## What has been proved

- At $a=2.5$, an exact whole-line steady profile passes through all 677 physical nodes of the same certified matching root. The nodal matching derivative is invertible, and the actual local matching branch through the root is locally unique. [Certified base profile and branch](outputs/CertifiedBaseProfile.lean)
- There exists $\delta>0$ such that this matching branch yields whole-line physical profiles for every $a\in[2.5,2.5+\delta]$. They connect the prescribed end states, pass through the corresponding nodes, and preserve the phase marker at zero and the physical bounds. The proof preserves the certified profile at the base parameter. The current result provides no numerical lower bound for $\delta$. [Local physical family](work/restart3-core/Restart3LocalPhysical.lean)
- At each admissible base inlet, the actual burnt-end trace is jointly strictly differentiable in the model parameter and inlet labels on both sides of (a=2.5). The graph agrees with the certified graph on the entire base slice. The result supplies the tail derivative for the local matching branch with the actual flow on all 676 finite segments. [Trace and branch theorems](outputs/Round2adPhysical.lean)
- On all 676 finite profile segments, the physical flow is jointly strictly differentiable in the model parameter and inlet state, including across ignition. The directional derivative solves the variational equation. [Finite-segment theorem](outputs/Round2acPhysical.lean) · [Variational equation](work/round2ac-theory/Round2acQuarterVariation.lean)
- At the burnt end, the signed modal coordinates vary smoothly with the parameter and state. A far-field orbit exists at admissible labels, and its trace is unique. [Modal coordinates](outputs/Round2abPhysical.lean) · [Tail selection](work/round2ab-cert/Round2abTailFamily.lean)
- All 2,708 frozen matrix rows and all 85 coverage groups have been checked in Lean. The assembled theorem proves that every absolute row sum is at most $8\times10^{-11}$. The bundled orbit corollary retains its explicit variation hypothesis. [Full row bound](work/round2u-rows/Round2uAllRows.lean)

## Remaining proof

Certify overlapping parameter intervals that continue the base branch over [2.5, 3], including invertibility along the branch and identification of the same root on each overlap. The overlap theorem supplies agreement given a common root, continuity and local uniqueness. Establish the regularity of the full family and its rightmost simple front marker, then prove the first longitudinal spectral crossing, nonlinear saturation, the front-speed amplitude law and orbital stability of the periodic branch. [Overlap theorem](work/restart3-red/Restart3Overlap.lean)

## Reproducing the checks

The current tree contains Lean source and this README. Some proofs read external certificate data during elaboration. The [reproducible project snapshot](https://github.com/Ruiming-Cao/viscous-detonation-hopf/tree/17125b2ba860dc1c67c50f23e6c63ca9534780d4) preserves the matching inputs, build driver, Lean 4.19.0 toolchain configuration and pinned mathlib dependency. The snapshot predates the burnt-end result and the full matrix certificate. Use it as a build base and overlay the audited sources from `main` before building.

```sh
git worktree add --detach ../viscous-hopf-check 17125b2ba860dc1c67c50f23e6c63ca9534780d4
cd ../viscous-hopf-check
git restore --source=main --worktree -- outputs/Round2adPhysical.lean work/round2ad-cert work/round2ad-kernel/Audit.lean work/restart1-builder work/restart1-red work/restart1-theory
cd outputs/HopfSpec
lake exe cache get
lake env python ../../tools/rebuild.py Round2adPhysical
```

The recorded Lean 4.19.0 audit used verified upstream artifacts and checked 51 public theorems in 19 new modules. Their transitive axioms are among `propext`, `Classical.choice` and `Quot.sound`. The published sources were matched against the audited source hashes. The audit did not rebuild the entire upstream graph from scratch. [Axiom audit query](work/round2ad-kernel/Audit.lean)

The half-line construction follows the Lyapunov–Perron method described in [Eldering's invariant manifold notes, Section 3.2](https://www.jaapeldering.nl/files/lect-ICMC-invarmflds.pdf). The finite-dimensional matching theorem uses the derivative of the actual trace in the moving modal coordinates.

The historical snapshot contains the packed row inputs for its original matrix subset. Replaying the full matrix additionally requires the packed inputs for all later rows. The source-only publication includes the row proofs and the assembly theorem. The local Lean check of the full row bound and orbit corollary reported only the three axioms above.

The local Lean 4.19.0 checks of the base profile and local physical family exited successfully and reported only `propext`, `Classical.choice` and `Quot.sound`. With the complete external inputs installed, `CertifiedBaseProfile` and `Restart3LocalPhysical` are the build targets for these results.

## Source layout

- [Profile proofs](outputs/proofs) are grouped by proof stage. The physical statements and data readers remain at their original locations under [outputs](outputs).
- [Tail certificates](work/remaining-tail/arcs) are grouped by ranges of ten arc indices.
- [Matrix certificates](work/round2u-rows/rows) are grouped by ranges of fifty row indices. The earlier data readers retain their original paths. Later data readers sit with their row proofs. [Group coverage](work/round2u-rows/groups) feeds the top-level matrix theorem.

Use `git ls-files '*.lean'` to list all Lean sources in a clone.
