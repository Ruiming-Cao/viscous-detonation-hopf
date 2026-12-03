import Round2lArcBound100
import Round2lArcBound101
namespace HopfSpec.Round2lArc.Seg10
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 10 s := by
  fin_cases s
  · exact bound10_0
  · exact bound10_1
  · exact bound10_2
  · exact bound10_3
  · exact bound10_4
  · exact bound10_5
  · exact bound10_6
  · exact bound10_7
theorem cInlet (s : Fin 8) : inlet (cTable (10:Fin 12) s 0)=cState (10:Fin 12) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (10:Fin 12) s 0) (cTable (10:Fin 12) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (10:Fin 12) s 0) (cTable (10:Fin 12) s 1) (cState (10:Fin 12) s 3) (cOrder (10:Fin 12)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (10:Fin 12) s 0)=state (10:Fin 12) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (10:Fin 12) s 0 j)=columns (10:Fin 12) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (10:Fin 12) s 0) (table (10:Fin 12) s 1) (dir (10:Fin 12) s 0) (dir (10:Fin 12) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (10:Fin 12) s 0) (table (10:Fin 12) s 1) (state (10:Fin 12) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (10:Fin 12) s 0 j) (dir (10:Fin 12) s 1 j) (columns (10:Fin 12) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2lArc.Seg10
