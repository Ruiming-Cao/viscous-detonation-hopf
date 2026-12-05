import Round2uBatch2256P0
import Round2uBatch2256P1
import Round2uBatch2256P2
import Round2uBatch2256P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2256S0N1536 : Budget r2256Packed 2256 r2256Den 0 1536 96 := @join r2256Packed 2256 r2256Den 0 768 768 48 48 r2256Part0 r2256Part1
private theorem r2256S1536N1172 : Budget r2256Packed 2256 r2256Den 1536 1172 106 := @join r2256Packed 2256 r2256Den 1536 768 404 70 36 r2256Part2 r2256Part3
private theorem r2256S0N2708 : Budget r2256Packed 2256 r2256Den 0 2708 202 := @join r2256Packed 2256 r2256Den 0 1536 1172 96 106 r2256S0N1536 r2256S1536N1172
theorem r2256 : (∑ j : Row, |coeff 2256 j|) ≤ 8/10^11 :=
  close_row 2256 (p:=r2256Packed) (d:=r2256Den) (b:=202) r2256Bits r2256Scale (by decide) r2256S0N2708
#print axioms r2256
end HopfSpec.MixedReport.FrozenRows.RowBatch
