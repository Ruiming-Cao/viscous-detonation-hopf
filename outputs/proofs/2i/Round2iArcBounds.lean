import Round2iArcBoundPart0
import Round2iArcBoundPart1
import Round2iArcBoundPart2
import Round2iArcBoundPart3
import Round2iArcBoundPart4
import Round2iArcBoundPart5
import Round2iArcBoundPart6
import Round2iArcBoundPart7
namespace HopfSpec.Round2iArc
open Round2hTaylor Round2iChain
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem all_bounds (s : Fin 32) : Bound s := by
  fin_cases s
  · exact bound0
  · exact bound1
  · exact bound2
  · exact bound3
  · exact bound4
  · exact bound5
  · exact bound6
  · exact bound7
  · exact bound8
  · exact bound9
  · exact bound10
  · exact bound11
  · exact bound12
  · exact bound13
  · exact bound14
  · exact bound15
  · exact bound16
  · exact bound17
  · exact bound18
  · exact bound19
  · exact bound20
  · exact bound21
  · exact bound22
  · exact bound23
  · exact bound24
  · exact bound25
  · exact bound26
  · exact bound27
  · exact bound28
  · exact bound29
  · exact bound30
  · exact bound31

theorem inlet_state (s : Fin 32) : inlet (table s 0)=state s 0 := funext (all_bounds s).1
theorem inlet_columns (s : Fin 32) (j : Fin 4) : inlet (dir s 0 j)=columns s 0 j :=
  funext ((all_bounds s).2.1 j)
theorem strict (s : Fin 32) : strictJetCheck (table s 0) (table s 1) (dir s 0) (dir s 1)=true :=
  (all_bounds s).2.2.1
theorem end_state (s : Fin 32) : endCheck (table s 0) (table s 1) (state s 3) 17=true :=
  (all_bounds s).2.2.2.1
theorem end_columns (s : Fin 32) (j : Fin 4) : endCheck (dir s 0 j) (dir s 1 j) (columns s 3 j) 17=true :=
  (all_bounds s).2.2.2.2 j
#print axioms inlet_state
#print axioms inlet_columns
#print axioms strict
#print axioms end_state
#print axioms end_columns
end HopfSpec.Round2iArc
