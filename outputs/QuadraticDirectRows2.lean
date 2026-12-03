import QuadraticDirectPart2_00
import QuadraticDirectPart2_01
import QuadraticDirectPart2_02
import QuadraticDirectPart2_03
import QuadraticDirectPart2_04
import QuadraticDirectPart2_05
import QuadraticDirectPart2_06
import QuadraticDirectPart2_07
import QuadraticDirectPart2_08
import QuadraticDirectPart2_09
import QuadraticDirectPart2_10
namespace HopfSpec.QuadraticDirect
theorem checkedGroup2 (b : Fin 43) : ∀ k : Fin 8,
    rowOK ((688+8*b.val+k.val)%2708) = true := by
  fin_cases b
  · exact directPart2_0
  · exact directPart2_1
  · exact directPart2_2
  · exact directPart2_3
  · exact directPart2_4
  · exact directPart2_5
  · exact directPart2_6
  · exact directPart2_7
  · exact directPart2_8
  · exact directPart2_9
  · exact directPart2_10
  · exact directPart2_11
  · exact directPart2_12
  · exact directPart2_13
  · exact directPart2_14
  · exact directPart2_15
  · exact directPart2_16
  · exact directPart2_17
  · exact directPart2_18
  · exact directPart2_19
  · exact directPart2_20
  · exact directPart2_21
  · exact directPart2_22
  · exact directPart2_23
  · exact directPart2_24
  · exact directPart2_25
  · exact directPart2_26
  · exact directPart2_27
  · exact directPart2_28
  · exact directPart2_29
  · exact directPart2_30
  · exact directPart2_31
  · exact directPart2_32
  · exact directPart2_33
  · exact directPart2_34
  · exact directPart2_35
  · exact directPart2_36
  · exact directPart2_37
  · exact directPart2_38
  · exact directPart2_39
  · exact directPart2_40
  · exact directPart2_41
  · exact directPart2_42

#print axioms checkedGroup2
end HopfSpec.QuadraticDirect
