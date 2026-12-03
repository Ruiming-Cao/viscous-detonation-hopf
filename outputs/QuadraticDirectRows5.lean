import QuadraticDirectPart5_00
import QuadraticDirectPart5_01
import QuadraticDirectPart5_02
import QuadraticDirectPart5_03
import QuadraticDirectPart5_04
import QuadraticDirectPart5_05
import QuadraticDirectPart5_06
import QuadraticDirectPart5_07
import QuadraticDirectPart5_08
import QuadraticDirectPart5_09
import QuadraticDirectPart5_10
namespace HopfSpec.QuadraticDirect
theorem checkedGroup5 (b : Fin 43) : ∀ k : Fin 8,
    rowOK ((1720+8*b.val+k.val)%2708) = true := by
  fin_cases b
  · exact directPart5_0
  · exact directPart5_1
  · exact directPart5_2
  · exact directPart5_3
  · exact directPart5_4
  · exact directPart5_5
  · exact directPart5_6
  · exact directPart5_7
  · exact directPart5_8
  · exact directPart5_9
  · exact directPart5_10
  · exact directPart5_11
  · exact directPart5_12
  · exact directPart5_13
  · exact directPart5_14
  · exact directPart5_15
  · exact directPart5_16
  · exact directPart5_17
  · exact directPart5_18
  · exact directPart5_19
  · exact directPart5_20
  · exact directPart5_21
  · exact directPart5_22
  · exact directPart5_23
  · exact directPart5_24
  · exact directPart5_25
  · exact directPart5_26
  · exact directPart5_27
  · exact directPart5_28
  · exact directPart5_29
  · exact directPart5_30
  · exact directPart5_31
  · exact directPart5_32
  · exact directPart5_33
  · exact directPart5_34
  · exact directPart5_35
  · exact directPart5_36
  · exact directPart5_37
  · exact directPart5_38
  · exact directPart5_39
  · exact directPart5_40
  · exact directPart5_41
  · exact directPart5_42

#print axioms checkedGroup5
end HopfSpec.QuadraticDirect
