import Round2mFirstBounds
import Round2mSeg1Bounds
import Round2mSeg2Bounds
import Round2mSeg3Bounds
import Round2mSeg4Bounds
import Round2mSeg5Bounds
import Round2mSeg6Bounds
import Round2mSeg7Bounds
import Round2mSeg8Bounds
import Round2mSeg9Bounds
import Round2mSeg10Bounds
import Round2mSeg11Bounds
import Round2mSeg12Bounds
import Round2mSeg13Bounds
import Round2mSeg14Bounds
import Round2mSeg15Bounds
import Round2mSeg16Bounds
import Round2mSeg17Bounds
namespace HopfSpec.Round2mArc
open Round2hTaylor
theorem cInlet (i : Fin 18) (s : Fin 8) : inlet (cTable i s 0)=cState i s 0 := by
  fin_cases i
  · exact First.cInlet s
  · exact Seg1.cInlet s
  · exact Seg2.cInlet s
  · exact Seg3.cInlet s
  · exact Seg4.cInlet s
  · exact Seg5.cInlet s
  · exact Seg6.cInlet s
  · exact Seg7.cInlet s
  · exact Seg8.cInlet s
  · exact Seg9.cInlet s
  · exact Seg10.cInlet s
  · exact Seg11.cInlet s
  · exact Seg12.cInlet s
  · exact Seg13.cInlet s
  · exact Seg14.cInlet s
  · exact Seg15.cInlet s
  · exact Seg16.cInlet s
  · exact Seg17.cInlet s
theorem cTube (i : Fin 18) (s : Fin 8) : tubeCheck physical (cTable i s 0) (cTable i s 1) (1/32)=true := by
  fin_cases i
  · exact First.cTube s
  · exact Seg1.cTube s
  · exact Seg2.cTube s
  · exact Seg3.cTube s
  · exact Seg4.cTube s
  · exact Seg5.cTube s
  · exact Seg6.cTube s
  · exact Seg7.cTube s
  · exact Seg8.cTube s
  · exact Seg9.cTube s
  · exact Seg10.cTube s
  · exact Seg11.cTube s
  · exact Seg12.cTube s
  · exact Seg13.cTube s
  · exact Seg14.cTube s
  · exact Seg15.cTube s
  · exact Seg16.cTube s
  · exact Seg17.cTube s
theorem cEnd (i : Fin 18) (s : Fin 8) : endCheck (cTable i s 0) (cTable i s 1) (cState i s 3) (cOrder i-1)=true := by
  fin_cases i
  · exact First.cEnd s
  · exact Seg1.cEnd s
  · exact Seg2.cEnd s
  · exact Seg3.cEnd s
  · exact Seg4.cEnd s
  · exact Seg5.cEnd s
  · exact Seg6.cEnd s
  · exact Seg7.cEnd s
  · exact Seg8.cEnd s
  · exact Seg9.cEnd s
  · exact Seg10.cEnd s
  · exact Seg11.cEnd s
  · exact Seg12.cEnd s
  · exact Seg13.cEnd s
  · exact Seg14.cEnd s
  · exact Seg15.cEnd s
  · exact Seg16.cEnd s
  · exact Seg17.cEnd s
theorem inlet_state (i : Fin 18) (s : Fin 8) : inlet (table i s 0)=state i s 0 := by
  fin_cases i
  · exact First.inlet_state s
  · exact Seg1.inlet_state s
  · exact Seg2.inlet_state s
  · exact Seg3.inlet_state s
  · exact Seg4.inlet_state s
  · exact Seg5.inlet_state s
  · exact Seg6.inlet_state s
  · exact Seg7.inlet_state s
  · exact Seg8.inlet_state s
  · exact Seg9.inlet_state s
  · exact Seg10.inlet_state s
  · exact Seg11.inlet_state s
  · exact Seg12.inlet_state s
  · exact Seg13.inlet_state s
  · exact Seg14.inlet_state s
  · exact Seg15.inlet_state s
  · exact Seg16.inlet_state s
  · exact Seg17.inlet_state s
theorem inlet_columns (i : Fin 18) (s : Fin 8) (j : Fin 4) : inlet (dir i s 0 j)=columns i s 0 j := by
  fin_cases i
  · exact First.inlet_columns s j
  · exact Seg1.inlet_columns s j
  · exact Seg2.inlet_columns s j
  · exact Seg3.inlet_columns s j
  · exact Seg4.inlet_columns s j
  · exact Seg5.inlet_columns s j
  · exact Seg6.inlet_columns s j
  · exact Seg7.inlet_columns s j
  · exact Seg8.inlet_columns s j
  · exact Seg9.inlet_columns s j
  · exact Seg10.inlet_columns s j
  · exact Seg11.inlet_columns s j
  · exact Seg12.inlet_columns s j
  · exact Seg13.inlet_columns s j
  · exact Seg14.inlet_columns s j
  · exact Seg15.inlet_columns s j
  · exact Seg16.inlet_columns s j
  · exact Seg17.inlet_columns s j
theorem strict (i : Fin 18) (s : Fin 8) :
    strictJetCheck (table i s 0) (table i s 1) (dir i s 0) (dir i s 1)=true := by
  fin_cases i
  · exact First.strict s
  · exact Seg1.strict s
  · exact Seg2.strict s
  · exact Seg3.strict s
  · exact Seg4.strict s
  · exact Seg5.strict s
  · exact Seg6.strict s
  · exact Seg7.strict s
  · exact Seg8.strict s
  · exact Seg9.strict s
  · exact Seg10.strict s
  · exact Seg11.strict s
  · exact Seg12.strict s
  · exact Seg13.strict s
  · exact Seg14.strict s
  · exact Seg15.strict s
  · exact Seg16.strict s
  · exact Seg17.strict s
theorem end_state (i : Fin 18) (s : Fin 8) :
    endCheck (table i s 0) (table i s 1) (state i s 3) 11=true := by
  fin_cases i
  · exact First.end_state s
  · exact Seg1.end_state s
  · exact Seg2.end_state s
  · exact Seg3.end_state s
  · exact Seg4.end_state s
  · exact Seg5.end_state s
  · exact Seg6.end_state s
  · exact Seg7.end_state s
  · exact Seg8.end_state s
  · exact Seg9.end_state s
  · exact Seg10.end_state s
  · exact Seg11.end_state s
  · exact Seg12.end_state s
  · exact Seg13.end_state s
  · exact Seg14.end_state s
  · exact Seg15.end_state s
  · exact Seg16.end_state s
  · exact Seg17.end_state s
theorem end_columns (i : Fin 18) (s : Fin 8) (j : Fin 4) :
    endCheck (dir i s 0 j) (dir i s 1 j) (columns i s 3 j) 11=true := by
  fin_cases i
  · exact First.end_columns s j
  · exact Seg1.end_columns s j
  · exact Seg2.end_columns s j
  · exact Seg3.end_columns s j
  · exact Seg4.end_columns s j
  · exact Seg5.end_columns s j
  · exact Seg6.end_columns s j
  · exact Seg7.end_columns s j
  · exact Seg8.end_columns s j
  · exact Seg9.end_columns s j
  · exact Seg10.end_columns s j
  · exact Seg11.end_columns s j
  · exact Seg12.end_columns s j
  · exact Seg13.end_columns s j
  · exact Seg14.end_columns s j
  · exact Seg15.end_columns s j
  · exact Seg16.end_columns s j
  · exact Seg17.end_columns s j
end HopfSpec.Round2mArc
