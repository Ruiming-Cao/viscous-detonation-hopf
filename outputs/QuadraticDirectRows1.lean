import QuadraticDirectPart1_00
import QuadraticDirectPart1_01
import QuadraticDirectPart1_02
import QuadraticDirectPart1_03
import QuadraticDirectPart1_04
import QuadraticDirectPart1_05
import QuadraticDirectPart1_06
import QuadraticDirectPart1_07
import QuadraticDirectPart1_08
import QuadraticDirectPart1_09
import QuadraticDirectPart1_10
namespace HopfSpec.QuadraticDirect
theorem checkedGroup1 (b : Fin 43) : ∀ k : Fin 8,
    rowOK ((344+8*b.val+k.val)%2708) = true := by
  fin_cases b
  · exact directPart1_0
  · exact directPart1_1
  · exact directPart1_2
  · exact directPart1_3
  · exact directPart1_4
  · exact directPart1_5
  · exact directPart1_6
  · exact directPart1_7
  · exact directPart1_8
  · exact directPart1_9
  · exact directPart1_10
  · exact directPart1_11
  · exact directPart1_12
  · exact directPart1_13
  · exact directPart1_14
  · exact directPart1_15
  · exact directPart1_16
  · exact directPart1_17
  · exact directPart1_18
  · exact directPart1_19
  · exact directPart1_20
  · exact directPart1_21
  · exact directPart1_22
  · exact directPart1_23
  · exact directPart1_24
  · exact directPart1_25
  · exact directPart1_26
  · exact directPart1_27
  · exact directPart1_28
  · exact directPart1_29
  · exact directPart1_30
  · exact directPart1_31
  · exact directPart1_32
  · exact directPart1_33
  · exact directPart1_34
  · exact directPart1_35
  · exact directPart1_36
  · exact directPart1_37
  · exact directPart1_38
  · exact directPart1_39
  · exact directPart1_40
  · exact directPart1_41
  · exact directPart1_42

#print axioms checkedGroup1
end HopfSpec.QuadraticDirect
