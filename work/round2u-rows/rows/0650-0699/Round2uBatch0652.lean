import Round2uBatch0652P0
import Round2uBatch0652P1
import Round2uBatch0652P2
import Round2uBatch0652P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0652S0N1536 : Budget r0652Packed 652 r0652Den 0 1536 687 := @join r0652Packed 652 r0652Den 0 768 768 128 559 r0652Part0 r0652Part1
private theorem r0652S1536N1172 : Budget r0652Packed 652 r0652Den 1536 1172 583 := @join r0652Packed 652 r0652Den 1536 768 404 558 25 r0652Part2 r0652Part3
private theorem r0652S0N2708 : Budget r0652Packed 652 r0652Den 0 2708 1270 := @join r0652Packed 652 r0652Den 0 1536 1172 687 583 r0652S0N1536 r0652S1536N1172
theorem r0652 : (∑ j : Row, |coeff 652 j|) ≤ 8/10^11 :=
  close_row 652 (p:=r0652Packed) (d:=r0652Den) (b:=1270) r0652Bits r0652Scale (by decide) r0652S0N2708
#print axioms r0652
end HopfSpec.MixedReport.FrozenRows.RowBatch
