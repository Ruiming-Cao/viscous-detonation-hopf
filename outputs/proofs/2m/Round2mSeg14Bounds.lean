import Round2mArcBound140
import Round2mArcBound141
namespace HopfSpec.Round2mArc.Seg14
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 14 s := by
  fin_cases s
  · exact bound14_0
  · exact bound14_1
  · exact bound14_2
  · exact bound14_3
  · exact bound14_4
  · exact bound14_5
  · exact bound14_6
  · exact bound14_7
theorem cInlet (s : Fin 8) : inlet (cTable (14:Fin 18) s 0)=cState (14:Fin 18) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (14:Fin 18) s 0) (cTable (14:Fin 18) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (14:Fin 18) s 0) (cTable (14:Fin 18) s 1) (cState (14:Fin 18) s 3) (cOrder (14:Fin 18)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (14:Fin 18) s 0)=state (14:Fin 18) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (14:Fin 18) s 0 j)=columns (14:Fin 18) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (14:Fin 18) s 0) (table (14:Fin 18) s 1) (dir (14:Fin 18) s 0) (dir (14:Fin 18) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (14:Fin 18) s 0) (table (14:Fin 18) s 1) (state (14:Fin 18) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (14:Fin 18) s 0 j) (dir (14:Fin 18) s 1 j) (columns (14:Fin 18) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2mArc.Seg14
