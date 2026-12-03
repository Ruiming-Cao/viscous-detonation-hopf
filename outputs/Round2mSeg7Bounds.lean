import Round2mArcBound70
import Round2mArcBound71
namespace HopfSpec.Round2mArc.Seg7
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 7 s := by
  fin_cases s
  · exact bound7_0
  · exact bound7_1
  · exact bound7_2
  · exact bound7_3
  · exact bound7_4
  · exact bound7_5
  · exact bound7_6
  · exact bound7_7
theorem cInlet (s : Fin 8) : inlet (cTable (7:Fin 18) s 0)=cState (7:Fin 18) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (7:Fin 18) s 0) (cTable (7:Fin 18) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (7:Fin 18) s 0) (cTable (7:Fin 18) s 1) (cState (7:Fin 18) s 3) (cOrder (7:Fin 18)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (7:Fin 18) s 0)=state (7:Fin 18) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (7:Fin 18) s 0 j)=columns (7:Fin 18) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (7:Fin 18) s 0) (table (7:Fin 18) s 1) (dir (7:Fin 18) s 0) (dir (7:Fin 18) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (7:Fin 18) s 0) (table (7:Fin 18) s 1) (state (7:Fin 18) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (7:Fin 18) s 0 j) (dir (7:Fin 18) s 1 j) (columns (7:Fin 18) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2mArc.Seg7
