import Round2uBatch0764P0
import Round2uBatch0764P1
import Round2uBatch0764P2
import Round2uBatch0764P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0764S0N1536 : Budget r0764Packed 764 r0764Den 0 1536 607 := @join r0764Packed 764 r0764Den 0 768 768 54 553 r0764Part0 r0764Part1
private theorem r0764S1536N1172 : Budget r0764Packed 764 r0764Den 1536 1172 615 := @join r0764Packed 764 r0764Den 1536 768 404 590 25 r0764Part2 r0764Part3
private theorem r0764S0N2708 : Budget r0764Packed 764 r0764Den 0 2708 1222 := @join r0764Packed 764 r0764Den 0 1536 1172 607 615 r0764S0N1536 r0764S1536N1172
theorem r0764 : (∑ j : Row, |coeff 764 j|) ≤ 8/10^11 :=
  close_row 764 (p:=r0764Packed) (d:=r0764Den) (b:=1222) r0764Bits r0764Scale (by decide) r0764S0N2708
#print axioms r0764
end HopfSpec.MixedReport.FrozenRows.RowBatch
