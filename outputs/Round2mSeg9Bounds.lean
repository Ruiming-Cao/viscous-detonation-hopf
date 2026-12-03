import Round2mArcBound90
import Round2mArcBound91
namespace HopfSpec.Round2mArc.Seg9
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 9 s := by
  fin_cases s
  · exact bound9_0
  · exact bound9_1
  · exact bound9_2
  · exact bound9_3
  · exact bound9_4
  · exact bound9_5
  · exact bound9_6
  · exact bound9_7
theorem cInlet (s : Fin 8) : inlet (cTable (9:Fin 18) s 0)=cState (9:Fin 18) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (9:Fin 18) s 0) (cTable (9:Fin 18) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (9:Fin 18) s 0) (cTable (9:Fin 18) s 1) (cState (9:Fin 18) s 3) (cOrder (9:Fin 18)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (9:Fin 18) s 0)=state (9:Fin 18) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (9:Fin 18) s 0 j)=columns (9:Fin 18) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (9:Fin 18) s 0) (table (9:Fin 18) s 1) (dir (9:Fin 18) s 0) (dir (9:Fin 18) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (9:Fin 18) s 0) (table (9:Fin 18) s 1) (state (9:Fin 18) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (9:Fin 18) s 0 j) (dir (9:Fin 18) s 1 j) (columns (9:Fin 18) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2mArc.Seg9
