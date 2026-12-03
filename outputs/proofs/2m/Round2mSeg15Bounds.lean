import Round2mArcBound150
import Round2mArcBound151
namespace HopfSpec.Round2mArc.Seg15
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 15 s := by
  fin_cases s
  · exact bound15_0
  · exact bound15_1
  · exact bound15_2
  · exact bound15_3
  · exact bound15_4
  · exact bound15_5
  · exact bound15_6
  · exact bound15_7
theorem cInlet (s : Fin 8) : inlet (cTable (15:Fin 18) s 0)=cState (15:Fin 18) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (15:Fin 18) s 0) (cTable (15:Fin 18) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (15:Fin 18) s 0) (cTable (15:Fin 18) s 1) (cState (15:Fin 18) s 3) (cOrder (15:Fin 18)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (15:Fin 18) s 0)=state (15:Fin 18) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (15:Fin 18) s 0 j)=columns (15:Fin 18) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (15:Fin 18) s 0) (table (15:Fin 18) s 1) (dir (15:Fin 18) s 0) (dir (15:Fin 18) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (15:Fin 18) s 0) (table (15:Fin 18) s 1) (state (15:Fin 18) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (15:Fin 18) s 0 j) (dir (15:Fin 18) s 1 j) (columns (15:Fin 18) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2mArc.Seg15
