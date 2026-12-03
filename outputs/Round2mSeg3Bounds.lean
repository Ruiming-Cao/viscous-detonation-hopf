import Round2mArcBound30
import Round2mArcBound31
namespace HopfSpec.Round2mArc.Seg3
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 3 s := by
  fin_cases s
  · exact bound3_0
  · exact bound3_1
  · exact bound3_2
  · exact bound3_3
  · exact bound3_4
  · exact bound3_5
  · exact bound3_6
  · exact bound3_7
theorem cInlet (s : Fin 8) : inlet (cTable (3:Fin 18) s 0)=cState (3:Fin 18) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (3:Fin 18) s 0) (cTable (3:Fin 18) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (3:Fin 18) s 0) (cTable (3:Fin 18) s 1) (cState (3:Fin 18) s 3) (cOrder (3:Fin 18)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (3:Fin 18) s 0)=state (3:Fin 18) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (3:Fin 18) s 0 j)=columns (3:Fin 18) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (3:Fin 18) s 0) (table (3:Fin 18) s 1) (dir (3:Fin 18) s 0) (dir (3:Fin 18) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (3:Fin 18) s 0) (table (3:Fin 18) s 1) (state (3:Fin 18) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (3:Fin 18) s 0 j) (dir (3:Fin 18) s 1 j) (columns (3:Fin 18) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2mArc.Seg3
