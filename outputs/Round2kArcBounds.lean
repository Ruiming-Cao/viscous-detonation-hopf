import Round2kArcBound00
import Round2kArcBound01
import Round2kArcBound10
import Round2kArcBound11
import Round2kArcBound20
import Round2kArcBound21
import Round2kArcBound30
import Round2kArcBound31
import Round2kArcBound40
import Round2kArcBound41
import Round2kArcBound50
import Round2kArcBound51
import Round2kArcBound60
import Round2kArcBound61
namespace HopfSpec.Round2kArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem all_bounds (i : Fin 7) (s : Fin 8) : Bound i s := by
  fin_cases i <;> fin_cases s
  · exact bound0_0
  · exact bound0_1
  · exact bound0_2
  · exact bound0_3
  · exact bound0_4
  · exact bound0_5
  · exact bound0_6
  · exact bound0_7
  · exact bound1_0
  · exact bound1_1
  · exact bound1_2
  · exact bound1_3
  · exact bound1_4
  · exact bound1_5
  · exact bound1_6
  · exact bound1_7
  · exact bound2_0
  · exact bound2_1
  · exact bound2_2
  · exact bound2_3
  · exact bound2_4
  · exact bound2_5
  · exact bound2_6
  · exact bound2_7
  · exact bound3_0
  · exact bound3_1
  · exact bound3_2
  · exact bound3_3
  · exact bound3_4
  · exact bound3_5
  · exact bound3_6
  · exact bound3_7
  · exact bound4_0
  · exact bound4_1
  · exact bound4_2
  · exact bound4_3
  · exact bound4_4
  · exact bound4_5
  · exact bound4_6
  · exact bound4_7
  · exact bound5_0
  · exact bound5_1
  · exact bound5_2
  · exact bound5_3
  · exact bound5_4
  · exact bound5_5
  · exact bound5_6
  · exact bound5_7
  · exact bound6_0
  · exact bound6_1
  · exact bound6_2
  · exact bound6_3
  · exact bound6_4
  · exact bound6_5
  · exact bound6_6
  · exact bound6_7
theorem cInlet (i : Fin 7) (s : Fin 8) : inlet (cTable i s 0)=cState i s 0 := funext (all_bounds i s).1
theorem cTube (i : Fin 7) (s : Fin 8) : tubeCheck physical (cTable i s 0) (cTable i s 1) (1/32)=true :=
  (all_bounds i s).2.1
theorem cEnd (i : Fin 7) (s : Fin 8) : endCheck (cTable i s 0) (cTable i s 1) (cState i s 3) (cOrder i-1)=true :=
  (all_bounds i s).2.2.1
theorem inlet_state (i : Fin 7) (s : Fin 8) : inlet (table i s 0)=state i s 0 :=
  funext (all_bounds i s).2.2.2.1
theorem inlet_columns (i : Fin 7) (s : Fin 8) (j : Fin 4) : inlet (dir i s 0 j)=columns i s 0 j :=
  funext ((all_bounds i s).2.2.2.2.1 j)
theorem strict (i : Fin 7) (s : Fin 8) :
    strictJetCheck (table i s 0) (table i s 1) (dir i s 0) (dir i s 1)=true :=
  (all_bounds i s).2.2.2.2.2.1
theorem end_state (i : Fin 7) (s : Fin 8) :
    endCheck (table i s 0) (table i s 1) (state i s 3) 11=true :=
  (all_bounds i s).2.2.2.2.2.2.1
theorem end_columns (i : Fin 7) (s : Fin 8) (j : Fin 4) :
    endCheck (dir i s 0 j) (dir i s 1 j) (columns i s 3 j) 11=true :=
  (all_bounds i s).2.2.2.2.2.2.2 j
end HopfSpec.Round2kArc
