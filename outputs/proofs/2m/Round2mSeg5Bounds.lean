import Round2mArcBound50
import Round2mArcBound51
namespace HopfSpec.Round2mArc.Seg5
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 5 s := by
  fin_cases s
  · exact bound5_0
  · exact bound5_1
  · exact bound5_2
  · exact bound5_3
  · exact bound5_4
  · exact bound5_5
  · exact bound5_6
  · exact bound5_7
theorem cInlet (s : Fin 8) : inlet (cTable (5:Fin 18) s 0)=cState (5:Fin 18) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (5:Fin 18) s 0) (cTable (5:Fin 18) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (5:Fin 18) s 0) (cTable (5:Fin 18) s 1) (cState (5:Fin 18) s 3) (cOrder (5:Fin 18)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (5:Fin 18) s 0)=state (5:Fin 18) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (5:Fin 18) s 0 j)=columns (5:Fin 18) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (5:Fin 18) s 0) (table (5:Fin 18) s 1) (dir (5:Fin 18) s 0) (dir (5:Fin 18) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (5:Fin 18) s 0) (table (5:Fin 18) s 1) (state (5:Fin 18) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (5:Fin 18) s 0 j) (dir (5:Fin 18) s 1 j) (columns (5:Fin 18) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2mArc.Seg5
