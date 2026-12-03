import Round2lArcBound80
import Round2lArcBound81
namespace HopfSpec.Round2lArc.Seg8
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 8 s := by
  fin_cases s
  · exact bound8_0
  · exact bound8_1
  · exact bound8_2
  · exact bound8_3
  · exact bound8_4
  · exact bound8_5
  · exact bound8_6
  · exact bound8_7
theorem cInlet (s : Fin 8) : inlet (cTable (8:Fin 12) s 0)=cState (8:Fin 12) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (8:Fin 12) s 0) (cTable (8:Fin 12) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (8:Fin 12) s 0) (cTable (8:Fin 12) s 1) (cState (8:Fin 12) s 3) (cOrder (8:Fin 12)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (8:Fin 12) s 0)=state (8:Fin 12) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (8:Fin 12) s 0 j)=columns (8:Fin 12) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (8:Fin 12) s 0) (table (8:Fin 12) s 1) (dir (8:Fin 12) s 0) (dir (8:Fin 12) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (8:Fin 12) s 0) (table (8:Fin 12) s 1) (state (8:Fin 12) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (8:Fin 12) s 0 j) (dir (8:Fin 12) s 1 j) (columns (8:Fin 12) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2lArc.Seg8
