import Round2mArcBound130
import Round2mArcBound131
namespace HopfSpec.Round2mArc.Seg13
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 13 s := by
  fin_cases s
  · exact bound13_0
  · exact bound13_1
  · exact bound13_2
  · exact bound13_3
  · exact bound13_4
  · exact bound13_5
  · exact bound13_6
  · exact bound13_7
theorem cInlet (s : Fin 8) : inlet (cTable (13:Fin 18) s 0)=cState (13:Fin 18) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (13:Fin 18) s 0) (cTable (13:Fin 18) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (13:Fin 18) s 0) (cTable (13:Fin 18) s 1) (cState (13:Fin 18) s 3) (cOrder (13:Fin 18)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (13:Fin 18) s 0)=state (13:Fin 18) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (13:Fin 18) s 0 j)=columns (13:Fin 18) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (13:Fin 18) s 0) (table (13:Fin 18) s 1) (dir (13:Fin 18) s 0) (dir (13:Fin 18) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (13:Fin 18) s 0) (table (13:Fin 18) s 1) (state (13:Fin 18) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (13:Fin 18) s 0 j) (dir (13:Fin 18) s 1 j) (columns (13:Fin 18) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2mArc.Seg13
