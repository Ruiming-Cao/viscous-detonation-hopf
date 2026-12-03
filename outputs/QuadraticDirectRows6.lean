import QuadraticDirectPart6_00
import QuadraticDirectPart6_01
import QuadraticDirectPart6_02
import QuadraticDirectPart6_03
import QuadraticDirectPart6_04
import QuadraticDirectPart6_05
import QuadraticDirectPart6_06
import QuadraticDirectPart6_07
import QuadraticDirectPart6_08
import QuadraticDirectPart6_09
import QuadraticDirectPart6_10
namespace HopfSpec.QuadraticDirect
theorem checkedGroup6 (b : Fin 43) : ∀ k : Fin 8,
    rowOK ((2064+8*b.val+k.val)%2708) = true := by
  fin_cases b
  · exact directPart6_0
  · exact directPart6_1
  · exact directPart6_2
  · exact directPart6_3
  · exact directPart6_4
  · exact directPart6_5
  · exact directPart6_6
  · exact directPart6_7
  · exact directPart6_8
  · exact directPart6_9
  · exact directPart6_10
  · exact directPart6_11
  · exact directPart6_12
  · exact directPart6_13
  · exact directPart6_14
  · exact directPart6_15
  · exact directPart6_16
  · exact directPart6_17
  · exact directPart6_18
  · exact directPart6_19
  · exact directPart6_20
  · exact directPart6_21
  · exact directPart6_22
  · exact directPart6_23
  · exact directPart6_24
  · exact directPart6_25
  · exact directPart6_26
  · exact directPart6_27
  · exact directPart6_28
  · exact directPart6_29
  · exact directPart6_30
  · exact directPart6_31
  · exact directPart6_32
  · exact directPart6_33
  · exact directPart6_34
  · exact directPart6_35
  · exact directPart6_36
  · exact directPart6_37
  · exact directPart6_38
  · exact directPart6_39
  · exact directPart6_40
  · exact directPart6_41
  · exact directPart6_42

#print axioms checkedGroup6
end HopfSpec.QuadraticDirect
