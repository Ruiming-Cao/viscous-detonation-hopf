import Round2mArcBound170
import Round2mArcBound171
namespace HopfSpec.Round2mArc.Seg17
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 17 s := by
  fin_cases s
  · exact bound17_0
  · exact bound17_1
  · exact bound17_2
  · exact bound17_3
  · exact bound17_4
  · exact bound17_5
  · exact bound17_6
  · exact bound17_7
theorem cInlet (s : Fin 8) : inlet (cTable (17:Fin 18) s 0)=cState (17:Fin 18) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (17:Fin 18) s 0) (cTable (17:Fin 18) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (17:Fin 18) s 0) (cTable (17:Fin 18) s 1) (cState (17:Fin 18) s 3) (cOrder (17:Fin 18)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (17:Fin 18) s 0)=state (17:Fin 18) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (17:Fin 18) s 0 j)=columns (17:Fin 18) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (17:Fin 18) s 0) (table (17:Fin 18) s 1) (dir (17:Fin 18) s 0) (dir (17:Fin 18) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (17:Fin 18) s 0) (table (17:Fin 18) s 1) (state (17:Fin 18) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (17:Fin 18) s 0 j) (dir (17:Fin 18) s 1 j) (columns (17:Fin 18) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2mArc.Seg17
