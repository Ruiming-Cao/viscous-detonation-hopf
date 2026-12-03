import QuadraticDirectPart3_00
import QuadraticDirectPart3_01
import QuadraticDirectPart3_02
import QuadraticDirectPart3_03
import QuadraticDirectPart3_04
import QuadraticDirectPart3_05
import QuadraticDirectPart3_06
import QuadraticDirectPart3_07
import QuadraticDirectPart3_08
import QuadraticDirectPart3_09
import QuadraticDirectPart3_10
namespace HopfSpec.QuadraticDirect
theorem checkedGroup3 (b : Fin 43) : ∀ k : Fin 8,
    rowOK ((1032+8*b.val+k.val)%2708) = true := by
  fin_cases b
  · exact directPart3_0
  · exact directPart3_1
  · exact directPart3_2
  · exact directPart3_3
  · exact directPart3_4
  · exact directPart3_5
  · exact directPart3_6
  · exact directPart3_7
  · exact directPart3_8
  · exact directPart3_9
  · exact directPart3_10
  · exact directPart3_11
  · exact directPart3_12
  · exact directPart3_13
  · exact directPart3_14
  · exact directPart3_15
  · exact directPart3_16
  · exact directPart3_17
  · exact directPart3_18
  · exact directPart3_19
  · exact directPart3_20
  · exact directPart3_21
  · exact directPart3_22
  · exact directPart3_23
  · exact directPart3_24
  · exact directPart3_25
  · exact directPart3_26
  · exact directPart3_27
  · exact directPart3_28
  · exact directPart3_29
  · exact directPart3_30
  · exact directPart3_31
  · exact directPart3_32
  · exact directPart3_33
  · exact directPart3_34
  · exact directPart3_35
  · exact directPart3_36
  · exact directPart3_37
  · exact directPart3_38
  · exact directPart3_39
  · exact directPart3_40
  · exact directPart3_41
  · exact directPart3_42

#print axioms checkedGroup3
end HopfSpec.QuadraticDirect
