import Round2mArcBound120
import Round2mArcBound121
namespace HopfSpec.Round2mArc.Seg12
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 12 s := by
  fin_cases s
  · exact bound12_0
  · exact bound12_1
  · exact bound12_2
  · exact bound12_3
  · exact bound12_4
  · exact bound12_5
  · exact bound12_6
  · exact bound12_7
theorem cInlet (s : Fin 8) : inlet (cTable (12:Fin 18) s 0)=cState (12:Fin 18) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (12:Fin 18) s 0) (cTable (12:Fin 18) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (12:Fin 18) s 0) (cTable (12:Fin 18) s 1) (cState (12:Fin 18) s 3) (cOrder (12:Fin 18)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (12:Fin 18) s 0)=state (12:Fin 18) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (12:Fin 18) s 0 j)=columns (12:Fin 18) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (12:Fin 18) s 0) (table (12:Fin 18) s 1) (dir (12:Fin 18) s 0) (dir (12:Fin 18) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (12:Fin 18) s 0) (table (12:Fin 18) s 1) (state (12:Fin 18) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (12:Fin 18) s 0 j) (dir (12:Fin 18) s 1 j) (columns (12:Fin 18) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2mArc.Seg12
