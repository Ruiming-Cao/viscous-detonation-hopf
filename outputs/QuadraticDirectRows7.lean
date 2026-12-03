import QuadraticDirectPart7_00
import QuadraticDirectPart7_01
import QuadraticDirectPart7_02
import QuadraticDirectPart7_03
import QuadraticDirectPart7_04
import QuadraticDirectPart7_05
import QuadraticDirectPart7_06
import QuadraticDirectPart7_07
import QuadraticDirectPart7_08
import QuadraticDirectPart7_09
import QuadraticDirectPart7_10
namespace HopfSpec.QuadraticDirect
theorem checkedGroup7 (b : Fin 43) : ∀ k : Fin 8,
    rowOK ((2408+8*b.val+k.val)%2708) = true := by
  fin_cases b
  · exact directPart7_0
  · exact directPart7_1
  · exact directPart7_2
  · exact directPart7_3
  · exact directPart7_4
  · exact directPart7_5
  · exact directPart7_6
  · exact directPart7_7
  · exact directPart7_8
  · exact directPart7_9
  · exact directPart7_10
  · exact directPart7_11
  · exact directPart7_12
  · exact directPart7_13
  · exact directPart7_14
  · exact directPart7_15
  · exact directPart7_16
  · exact directPart7_17
  · exact directPart7_18
  · exact directPart7_19
  · exact directPart7_20
  · exact directPart7_21
  · exact directPart7_22
  · exact directPart7_23
  · exact directPart7_24
  · exact directPart7_25
  · exact directPart7_26
  · exact directPart7_27
  · exact directPart7_28
  · exact directPart7_29
  · exact directPart7_30
  · exact directPart7_31
  · exact directPart7_32
  · exact directPart7_33
  · exact directPart7_34
  · exact directPart7_35
  · exact directPart7_36
  · exact directPart7_37
  · exact directPart7_38
  · exact directPart7_39
  · exact directPart7_40
  · exact directPart7_41
  · exact directPart7_42

#print axioms checkedGroup7
end HopfSpec.QuadraticDirect
