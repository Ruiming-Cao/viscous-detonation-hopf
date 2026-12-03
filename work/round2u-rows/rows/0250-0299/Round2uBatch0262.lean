import Round2uBatch0262P0
import Round2uBatch0262P1
import Round2uBatch0262P2
import Round2uBatch0262P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0262S0N1536 : Budget r0262Packed 262 r0262Den 0 1536 3853 := @join r0262Packed 262 r0262Den 0 768 768 1553 2300 r0262Part0 r0262Part1
private theorem r0262S1536N1172 : Budget r0262Packed 262 r0262Den 1536 1172 2479 := @join r0262Packed 262 r0262Den 1536 768 404 2454 25 r0262Part2 r0262Part3
private theorem r0262S0N2708 : Budget r0262Packed 262 r0262Den 0 2708 6332 := @join r0262Packed 262 r0262Den 0 1536 1172 3853 2479 r0262S0N1536 r0262S1536N1172
theorem r0262 : (∑ j : Row, |coeff 262 j|) ≤ 8/10^11 :=
  close_row 262 (p:=r0262Packed) (d:=r0262Den) (b:=6332) r0262Bits r0262Scale (by decide) r0262S0N2708
#print axioms r0262
end HopfSpec.MixedReport.FrozenRows.RowBatch
