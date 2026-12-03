import Round2lArcBound20
import Round2lArcBound21
namespace HopfSpec.Round2lArc.Seg2
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 2 s := by
  fin_cases s
  · exact bound2_0
  · exact bound2_1
  · exact bound2_2
  · exact bound2_3
  · exact bound2_4
  · exact bound2_5
  · exact bound2_6
  · exact bound2_7
theorem cInlet (s : Fin 8) : inlet (cTable (2:Fin 12) s 0)=cState (2:Fin 12) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (2:Fin 12) s 0) (cTable (2:Fin 12) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (2:Fin 12) s 0) (cTable (2:Fin 12) s 1) (cState (2:Fin 12) s 3) (cOrder (2:Fin 12)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (2:Fin 12) s 0)=state (2:Fin 12) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (2:Fin 12) s 0 j)=columns (2:Fin 12) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (2:Fin 12) s 0) (table (2:Fin 12) s 1) (dir (2:Fin 12) s 0) (dir (2:Fin 12) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (2:Fin 12) s 0) (table (2:Fin 12) s 1) (state (2:Fin 12) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (2:Fin 12) s 0 j) (dir (2:Fin 12) s 1 j) (columns (2:Fin 12) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2lArc.Seg2
