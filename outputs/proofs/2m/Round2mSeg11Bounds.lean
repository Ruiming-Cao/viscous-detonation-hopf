import Round2mArcBound110
import Round2mArcBound111
namespace HopfSpec.Round2mArc.Seg11
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 11 s := by
  fin_cases s
  · exact bound11_0
  · exact bound11_1
  · exact bound11_2
  · exact bound11_3
  · exact bound11_4
  · exact bound11_5
  · exact bound11_6
  · exact bound11_7
theorem cInlet (s : Fin 8) : inlet (cTable (11:Fin 18) s 0)=cState (11:Fin 18) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (11:Fin 18) s 0) (cTable (11:Fin 18) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (11:Fin 18) s 0) (cTable (11:Fin 18) s 1) (cState (11:Fin 18) s 3) (cOrder (11:Fin 18)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (11:Fin 18) s 0)=state (11:Fin 18) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (11:Fin 18) s 0 j)=columns (11:Fin 18) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (11:Fin 18) s 0) (table (11:Fin 18) s 1) (dir (11:Fin 18) s 0) (dir (11:Fin 18) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (11:Fin 18) s 0) (table (11:Fin 18) s 1) (state (11:Fin 18) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (11:Fin 18) s 0 j) (dir (11:Fin 18) s 1 j) (columns (11:Fin 18) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2mArc.Seg11
