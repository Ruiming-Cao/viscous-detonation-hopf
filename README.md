# Longitudinal Hopf bifurcation of one-dimensional viscous detonations

This repository contains Lean proofs about steady profiles and longitudinal pulsations in a fixed one-dimensional viscous detonation model. The target theorem for the specified physical wave family is [`FinalStatement`](outputs/HopfSpec/HopfSpec/Statement.lean). It remains open. The same file defines `ClosedRealization`, a weaker existence claim.

## What has been proved

- On all 676 finite profile segments, the physical flow is jointly strictly differentiable in the model parameter and inlet state, including across ignition. The directional derivative solves the variational equation. [Finite-segment theorem](outputs/Round2acPhysical.lean) · [Variational equation](work/round2ac-theory/Round2acQuarterVariation.lean)
- At the burnt end, the signed modal coordinates vary smoothly with the parameter and state. A far-field orbit exists at admissible labels, and its trace is unique. [Modal coordinates](outputs/Round2abPhysical.lean) · [Tail selection](work/round2ab-cert/Round2abTailFamily.lean)
- A whole-line orbit connecting the prescribed end states gives a steady PDE profile with positive specific volume, internal energy at least 1/20, and species bounds and monotonicity. The base matching theorem constructs such a profile conditional on bounds for a frozen matrix with 2,708 rows. [Physical profile and matching theorem](outputs/Round2yPhysical.lean) · [Matrix assembly](work/round2u-cert/Round2uAssembly.lean)

## Remaining proof

Complete the matrix row bounds at the base parameter and prove joint strict differentiability of the actual burnt-end trace in parameter and inlet label. The finite-segment theorem supplies the other flow derivatives for the [local branch construction](outputs/Round2acPhysical.lean). The remaining global tasks are to continue the specified family over [2.5, 3], establish its first spectral crossing, and prove saturation, the front-speed amplitude law and orbital stability of the periodic branch.

## Reproducing the checks

The current tree contains Lean source and this README. Some proofs read external certificate data during elaboration. The [reproducible project snapshot](https://github.com/Ruiming-Cao/viscous-detonation-hopf/tree/17125b2ba860dc1c67c50f23e6c63ca9534780d4) preserves the matching inputs, build driver, Lean 4.19.0 toolchain configuration and pinned mathlib dependency. To check the published sources with those files, start in a clone of this repository and run:

```sh
git worktree add --detach ../viscous-hopf-check 17125b2ba860dc1c67c50f23e6c63ca9534780d4
cd ../viscous-hopf-check
python tools/rebuild.py --plan
cd outputs/HopfSpec
lake exe cache get
lake env python ../../tools/rebuild.py HopfSpec.Statement
lake env python ../../tools/rebuild.py
```

The last command builds the finite-segment proof and checks 30 public axiom reports. The recorded audit used verified upstream artifacts. Its reported axioms were `propext`, `Classical.choice` and `Quot.sound`. A clean rebuild of the entire dependency graph was not verified for this release. [Audit declarations](work/round2ac-kernel/Audit.lean)

## Source layout

- [Profile proofs](outputs/proofs) are grouped by proof stage. The physical statements and data readers remain at their original locations under [outputs](outputs).
- [Tail certificates](work/remaining-tail/arcs) are grouped by ranges of ten arc indices.
- [Matrix certificates](work/round2u-rows/rows) are grouped by ranges of fifty row indices. Modules that load external packed inputs remain beside their original data paths.

Use `git ls-files '*.lean'` to list all Lean sources in a clone. The reproducible snapshot above contains the same Lean modules in their original layout.
