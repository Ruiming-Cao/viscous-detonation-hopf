import Round2uBatch0794P0
import Round2uBatch0794P1
import Round2uBatch0794P2
import Round2uBatch0794P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0794S0N1536 : Budget r0794Packed 794 r0794Den 0 1536 2332 := @join r0794Packed 794 r0794Den 0 768 768 48 2284 r0794Part0 r0794Part1
private theorem r0794S1536N1172 : Budget r0794Packed 794 r0794Den 1536 1172 2227 := @join r0794Packed 794 r0794Den 1536 768 404 2201 26 r0794Part2 r0794Part3
private theorem r0794S0N2708 : Budget r0794Packed 794 r0794Den 0 2708 4559 := @join r0794Packed 794 r0794Den 0 1536 1172 2332 2227 r0794S0N1536 r0794S1536N1172
theorem r0794 : (∑ j : Row, |coeff 794 j|) ≤ 8/10^11 :=
  close_row 794 (p:=r0794Packed) (d:=r0794Den) (b:=4559) r0794Bits r0794Scale (by decide) r0794S0N2708
#print axioms r0794
end HopfSpec.MixedReport.FrozenRows.RowBatch
