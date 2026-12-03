import Round2uBatch0216P0
import Round2uBatch0216P1
import Round2uBatch0216P2
import Round2uBatch0216P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0216S0N1536 : Budget r0216Packed 216 r0216Den 0 1536 1008 := @join r0216Packed 216 r0216Den 0 768 768 409 599 r0216Part0 r0216Part1
private theorem r0216S1536N1172 : Budget r0216Packed 216 r0216Den 1536 1172 656 := @join r0216Packed 216 r0216Den 1536 768 404 631 25 r0216Part2 r0216Part3
private theorem r0216S0N2708 : Budget r0216Packed 216 r0216Den 0 2708 1664 := @join r0216Packed 216 r0216Den 0 1536 1172 1008 656 r0216S0N1536 r0216S1536N1172
theorem r0216 : (∑ j : Row, |coeff 216 j|) ≤ 8/10^11 :=
  close_row 216 (p:=r0216Packed) (d:=r0216Den) (b:=1664) r0216Bits r0216Scale (by decide) r0216S0N2708
#print axioms r0216
end HopfSpec.MixedReport.FrozenRows.RowBatch
