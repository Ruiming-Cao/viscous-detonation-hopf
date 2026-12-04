import Round2adGreen
import Round2adMargin
import Round2adNeighborhood
import Round2adFrozenPaths
import Round2adPathContinuity
import Restart1Fixed
import Round2adStrictPaths
import Restart1Superposition
import Restart1LocalSuperposition
import Restart1ActualForcing
import Round2adActualContinuity
import Restart1Moving
import Restart1Slice
import Round2adInverse
import Round2adRelabel
import Round2adMovingTrace
import Restart1Family
import Restart1ActualPath
import Round2adPhysical
import Lean.Util.CollectAxioms
open Lean Elab Command in
run_cmd do
  let env ← getEnv
  for modName in [`Round2adGreen, `Round2adMargin, `Round2adNeighborhood, `Round2adFrozenPaths, `Round2adPathContinuity, `Restart1Fixed, `Round2adStrictPaths, `Restart1Superposition, `Restart1LocalSuperposition, `Restart1ActualForcing, `Round2adActualContinuity, `Restart1Moving, `Restart1Slice, `Round2adInverse, `Round2adRelabel, `Round2adMovingTrace, `Restart1Family, `Restart1ActualPath, `Round2adPhysical] do
    let some i := env.getModuleIdx? modName | throwError "Missing module {modName}"
    for c in env.header.moduleData[i.toNat]!.constants do
      if c.isAxiom then throwError "Round module contains an axiom: {c.name}"
      if c.isTheorem && !c.name.isInternal then
        let axioms ← Lean.collectAxioms c.name
        logInfo m!"AXIOMS {modName} {c.name} {axioms.toList}"
