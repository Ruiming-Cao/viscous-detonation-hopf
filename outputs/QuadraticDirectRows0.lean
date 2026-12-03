import QuadraticDirectPart0_00
import QuadraticDirectPart0_01
import QuadraticDirectPart0_02
import QuadraticDirectPart0_03
import QuadraticDirectPart0_04
import QuadraticDirectPart0_05
import QuadraticDirectPart0_06
import QuadraticDirectPart0_07
import QuadraticDirectPart0_08
import QuadraticDirectPart0_09
import QuadraticDirectPart0_10
namespace HopfSpec.QuadraticDirect
theorem checkedGroup0 (b : Fin 43) : ∀ k : Fin 8,
    rowOK ((0+8*b.val+k.val)%2708) = true := by
  fin_cases b
  · exact directPart0_0
  · exact directPart0_1
  · exact directPart0_2
  · exact directPart0_3
  · exact directPart0_4
  · exact directPart0_5
  · exact directPart0_6
  · exact directPart0_7
  · exact directPart0_8
  · exact directPart0_9
  · exact directPart0_10
  · exact directPart0_11
  · exact directPart0_12
  · exact directPart0_13
  · exact directPart0_14
  · exact directPart0_15
  · exact directPart0_16
  · exact directPart0_17
  · exact directPart0_18
  · exact directPart0_19
  · exact directPart0_20
  · exact directPart0_21
  · exact directPart0_22
  · exact directPart0_23
  · exact directPart0_24
  · exact directPart0_25
  · exact directPart0_26
  · exact directPart0_27
  · exact directPart0_28
  · exact directPart0_29
  · exact directPart0_30
  · exact directPart0_31
  · exact directPart0_32
  · exact directPart0_33
  · exact directPart0_34
  · exact directPart0_35
  · exact directPart0_36
  · exact directPart0_37
  · exact directPart0_38
  · exact directPart0_39
  · exact directPart0_40
  · exact directPart0_41
  · exact directPart0_42

#print axioms checkedGroup0
end HopfSpec.QuadraticDirect
