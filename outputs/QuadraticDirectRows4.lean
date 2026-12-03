import QuadraticDirectPart4_00
import QuadraticDirectPart4_01
import QuadraticDirectPart4_02
import QuadraticDirectPart4_03
import QuadraticDirectPart4_04
import QuadraticDirectPart4_05
import QuadraticDirectPart4_06
import QuadraticDirectPart4_07
import QuadraticDirectPart4_08
import QuadraticDirectPart4_09
import QuadraticDirectPart4_10
namespace HopfSpec.QuadraticDirect
theorem checkedGroup4 (b : Fin 43) : ∀ k : Fin 8,
    rowOK ((1376+8*b.val+k.val)%2708) = true := by
  fin_cases b
  · exact directPart4_0
  · exact directPart4_1
  · exact directPart4_2
  · exact directPart4_3
  · exact directPart4_4
  · exact directPart4_5
  · exact directPart4_6
  · exact directPart4_7
  · exact directPart4_8
  · exact directPart4_9
  · exact directPart4_10
  · exact directPart4_11
  · exact directPart4_12
  · exact directPart4_13
  · exact directPart4_14
  · exact directPart4_15
  · exact directPart4_16
  · exact directPart4_17
  · exact directPart4_18
  · exact directPart4_19
  · exact directPart4_20
  · exact directPart4_21
  · exact directPart4_22
  · exact directPart4_23
  · exact directPart4_24
  · exact directPart4_25
  · exact directPart4_26
  · exact directPart4_27
  · exact directPart4_28
  · exact directPart4_29
  · exact directPart4_30
  · exact directPart4_31
  · exact directPart4_32
  · exact directPart4_33
  · exact directPart4_34
  · exact directPart4_35
  · exact directPart4_36
  · exact directPart4_37
  · exact directPart4_38
  · exact directPart4_39
  · exact directPart4_40
  · exact directPart4_41
  · exact directPart4_42

#print axioms checkedGroup4
end HopfSpec.QuadraticDirect
