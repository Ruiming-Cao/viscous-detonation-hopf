import Round2uBatch1211P0
import Round2uBatch1211P1
import Round2uBatch1211P2
import Round2uBatch1211P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1211S0N1536 : Budget r1211Packed 1211 r1211Den 0 1536 410 := @join r1211Packed 1211 r1211Den 0 768 768 48 362 r1211Part0 r1211Part1
private theorem r1211S1536N1172 : Budget r1211Packed 1211 r1211Den 1536 1172 775 := @join r1211Packed 1211 r1211Den 1536 768 404 750 25 r1211Part2 r1211Part3
private theorem r1211S0N2708 : Budget r1211Packed 1211 r1211Den 0 2708 1185 := @join r1211Packed 1211 r1211Den 0 1536 1172 410 775 r1211S0N1536 r1211S1536N1172
theorem r1211 : (∑ j : Row, |coeff 1211 j|) ≤ 8/10^11 :=
  close_row 1211 (p:=r1211Packed) (d:=r1211Den) (b:=1185) r1211Bits r1211Scale (by decide) r1211S0N2708
#print axioms r1211
end HopfSpec.MixedReport.FrozenRows.RowBatch
