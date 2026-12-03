import Round2uBatch0012P0
import Round2uBatch0012P1
import Round2uBatch0012P2
import Round2uBatch0012P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0012S0N1536 : Budget r0012Packed 12 r0012Den 0 1536 1140 := @join r0012Packed 12 r0012Den 0 768 768 540 600 r0012Part0 r0012Part1
private theorem r0012S1536N1172 : Budget r0012Packed 12 r0012Den 1536 1172 624 := @join r0012Packed 12 r0012Den 1536 768 404 599 25 r0012Part2 r0012Part3
private theorem r0012S0N2708 : Budget r0012Packed 12 r0012Den 0 2708 1764 := @join r0012Packed 12 r0012Den 0 1536 1172 1140 624 r0012S0N1536 r0012S1536N1172
theorem r0012 : (∑ j : Row, |coeff 12 j|) ≤ 8/10^11 :=
  close_row 12 (p:=r0012Packed) (d:=r0012Den) (b:=1764) r0012Bits r0012Scale (by decide) r0012S0N2708
#print axioms r0012
end HopfSpec.MixedReport.FrozenRows.RowBatch
