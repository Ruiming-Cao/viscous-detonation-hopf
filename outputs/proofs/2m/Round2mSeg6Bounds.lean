import Round2mArcBound60
import Round2mArcBound61
namespace HopfSpec.Round2mArc.Seg6
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 6 s := by
  fin_cases s
  · exact bound6_0
  · exact bound6_1
  · exact bound6_2
  · exact bound6_3
  · exact bound6_4
  · exact bound6_5
  · exact bound6_6
  · exact bound6_7
theorem cInlet (s : Fin 8) : inlet (cTable (6:Fin 18) s 0)=cState (6:Fin 18) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (6:Fin 18) s 0) (cTable (6:Fin 18) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (6:Fin 18) s 0) (cTable (6:Fin 18) s 1) (cState (6:Fin 18) s 3) (cOrder (6:Fin 18)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (6:Fin 18) s 0)=state (6:Fin 18) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (6:Fin 18) s 0 j)=columns (6:Fin 18) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (6:Fin 18) s 0) (table (6:Fin 18) s 1) (dir (6:Fin 18) s 0) (dir (6:Fin 18) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (6:Fin 18) s 0) (table (6:Fin 18) s 1) (state (6:Fin 18) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (6:Fin 18) s 0 j) (dir (6:Fin 18) s 1 j) (columns (6:Fin 18) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2mArc.Seg6
