import Round2uBatch2112P0
import Round2uBatch2112P1
import Round2uBatch2112P2
import Round2uBatch2112P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2112S0N1536 : Budget r2112Packed 2112 r2112Den 0 1536 96 := @join r2112Packed 2112 r2112Den 0 768 768 48 48 r2112Part0 r2112Part1
private theorem r2112S1536N1172 : Budget r2112Packed 2112 r2112Den 1536 1172 141 := @join r2112Packed 2112 r2112Den 1536 768 404 116 25 r2112Part2 r2112Part3
private theorem r2112S0N2708 : Budget r2112Packed 2112 r2112Den 0 2708 237 := @join r2112Packed 2112 r2112Den 0 1536 1172 96 141 r2112S0N1536 r2112S1536N1172
theorem r2112 : (∑ j : Row, |coeff 2112 j|) ≤ 8/10^11 :=
  close_row 2112 (p:=r2112Packed) (d:=r2112Den) (b:=237) r2112Bits r2112Scale (by decide) r2112S0N2708
#print axioms r2112
end HopfSpec.MixedReport.FrozenRows.RowBatch
