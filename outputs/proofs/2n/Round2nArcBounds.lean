import Round2nFirstBounds
import Round2nSeg1Bounds
namespace HopfSpec.Round2nArc
open Round2hTaylor
theorem cInlet (i : Fin 2) (s : Fin 8) : inlet (cTable i s 0)=cState i s 0 := by
  fin_cases i
  · exact First.cInlet s
  · exact Seg1.cInlet s
theorem cTube (i : Fin 2) (s : Fin 8) : tubeCheck physical (cTable i s 0) (cTable i s 1) (1/32)=true := by
  fin_cases i
  · exact First.cTube s
  · exact Seg1.cTube s
theorem cEnd (i : Fin 2) (s : Fin 8) : endCheck (cTable i s 0) (cTable i s 1) (cState i s 3) (cOrder i-1)=true := by
  fin_cases i
  · exact First.cEnd s
  · exact Seg1.cEnd s
theorem inlet_state (i : Fin 2) (s : Fin 8) : inlet (table i s 0)=state i s 0 := by
  fin_cases i
  · exact First.inlet_state s
  · exact Seg1.inlet_state s
theorem inlet_columns (i : Fin 2) (s : Fin 8) (j : Fin 4) : inlet (dir i s 0 j)=columns i s 0 j := by
  fin_cases i
  · exact First.inlet_columns s j
  · exact Seg1.inlet_columns s j
theorem strict (i : Fin 2) (s : Fin 8) :
    strictJetCheck (table i s 0) (table i s 1) (dir i s 0) (dir i s 1)=true := by
  fin_cases i
  · exact First.strict s
  · exact Seg1.strict s
theorem end_state (i : Fin 2) (s : Fin 8) :
    endCheck (table i s 0) (table i s 1) (state i s 3) 9=true := by
  fin_cases i
  · exact First.end_state s
  · exact Seg1.end_state s
theorem end_columns (i : Fin 2) (s : Fin 8) (j : Fin 4) :
    endCheck (dir i s 0 j) (dir i s 1 j) (columns i s 3 j) 9=true := by
  fin_cases i
  · exact First.end_columns s j
  · exact Seg1.end_columns s j
end HopfSpec.Round2nArc
