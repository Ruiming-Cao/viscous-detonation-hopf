import Round2lArcBound00
import Round2lArcBound01
namespace HopfSpec.Round2lArc.First
open Round2hTaylor
theorem all_bounds (s : Fin 8) : Bound 0 s := by
  fin_cases s
  · exact bound0_0
  · exact bound0_1
  · exact bound0_2
  · exact bound0_3
  · exact bound0_4
  · exact bound0_5
  · exact bound0_6
  · exact bound0_7
theorem cInlet (s : Fin 8) : inlet (cTable (0:Fin 12) s 0)=cState (0:Fin 12) s 0 := funext (all_bounds s).1
theorem cTube (s : Fin 8) : tubeCheck physical (cTable (0:Fin 12) s 0) (cTable (0:Fin 12) s 1) (1/32)=true :=
  (all_bounds s).2.1
theorem cEnd (s : Fin 8) : endCheck (cTable (0:Fin 12) s 0) (cTable (0:Fin 12) s 1) (cState (0:Fin 12) s 3) (cOrder (0:Fin 12)-1)=true :=
  (all_bounds s).2.2.1
theorem inlet_state (s : Fin 8) : inlet (table (0:Fin 12) s 0)=state (0:Fin 12) s 0 :=
  funext (all_bounds s).2.2.2.1
theorem inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir (0:Fin 12) s 0 j)=columns (0:Fin 12) s 0 j :=
  funext ((all_bounds s).2.2.2.2.1 j)
theorem strict (s : Fin 8) :
    strictJetCheck (table (0:Fin 12) s 0) (table (0:Fin 12) s 1) (dir (0:Fin 12) s 0) (dir (0:Fin 12) s 1)=true :=
  (all_bounds s).2.2.2.2.2.1
theorem end_state (s : Fin 8) :
    endCheck (table (0:Fin 12) s 0) (table (0:Fin 12) s 1) (state (0:Fin 12) s 3) 11=true :=
  (all_bounds s).2.2.2.2.2.2.1
theorem end_columns (s : Fin 8) (j : Fin 4) :
    endCheck (dir (0:Fin 12) s 0 j) (dir (0:Fin 12) s 1 j) (columns (0:Fin 12) s 3 j) 11=true :=
  (all_bounds s).2.2.2.2.2.2.2 j
end HopfSpec.Round2lArc.First
