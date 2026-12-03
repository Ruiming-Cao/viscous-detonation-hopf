import Round2mArcBound160
import Round2mArcBound161
namespace HopfSpec.Round2mArc.Seg16
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 16 s := by
  fin_cases s
  · exact bound16_0
  · exact bound16_1
  · exact bound16_2
  · exact bound16_3
  · exact bound16_4
  · exact bound16_5
  · exact bound16_6
  · exact bound16_7
theorem cInlet (s : Fin 8) : inlet (cTable (16:Fin 18) s 0)=cState (16:Fin 18) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (16:Fin 18) s 0) (cTable (16:Fin 18) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (16:Fin 18) s 0) (cTable (16:Fin 18) s 1) (cState (16:Fin 18) s 3) (cOrder (16:Fin 18)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (16:Fin 18) s 0)=state (16:Fin 18) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (16:Fin 18) s 0 j)=columns (16:Fin 18) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (16:Fin 18) s 0) (table (16:Fin 18) s 1) (dir (16:Fin 18) s 0) (dir (16:Fin 18) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (16:Fin 18) s 0) (table (16:Fin 18) s 1) (state (16:Fin 18) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (16:Fin 18) s 0 j) (dir (16:Fin 18) s 1 j) (columns (16:Fin 18) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2mArc.Seg16
