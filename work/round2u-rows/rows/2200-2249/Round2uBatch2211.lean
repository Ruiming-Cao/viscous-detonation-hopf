import Round2uBatch2211P0
import Round2uBatch2211P1
import Round2uBatch2211P2
import Round2uBatch2211P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2211S0N1536 : Budget r2211Packed 2211 r2211Den 0 1536 96 := @join r2211Packed 2211 r2211Den 0 768 768 48 48 r2211Part0 r2211Part1
private theorem r2211S1536N1172 : Budget r2211Packed 2211 r2211Den 1536 1172 150 := @join r2211Packed 2211 r2211Den 1536 768 404 125 25 r2211Part2 r2211Part3
private theorem r2211S0N2708 : Budget r2211Packed 2211 r2211Den 0 2708 246 := @join r2211Packed 2211 r2211Den 0 1536 1172 96 150 r2211S0N1536 r2211S1536N1172
theorem r2211 : (∑ j : Row, |coeff 2211 j|) ≤ 8/10^11 :=
  close_row 2211 (p:=r2211Packed) (d:=r2211Den) (b:=246) r2211Bits r2211Scale (by decide) r2211S0N2708
#print axioms r2211
end HopfSpec.MixedReport.FrozenRows.RowBatch
