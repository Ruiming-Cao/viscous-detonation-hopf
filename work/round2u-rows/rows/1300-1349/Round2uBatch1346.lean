import Round2uBatch1346P0
import Round2uBatch1346P1
import Round2uBatch1346P2
import Round2uBatch1346P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1346S0N1536 : Budget r1346Packed 1346 r1346Den 0 1536 779 := @join r1346Packed 1346 r1346Den 0 768 768 48 731 r1346Part0 r1346Part1
private theorem r1346S1536N1172 : Budget r1346Packed 1346 r1346Den 1536 1172 2453 := @join r1346Packed 1346 r1346Den 1536 768 404 2427 26 r1346Part2 r1346Part3
private theorem r1346S0N2708 : Budget r1346Packed 1346 r1346Den 0 2708 3232 := @join r1346Packed 1346 r1346Den 0 1536 1172 779 2453 r1346S0N1536 r1346S1536N1172
theorem r1346 : (∑ j : Row, |coeff 1346 j|) ≤ 8/10^11 :=
  close_row 1346 (p:=r1346Packed) (d:=r1346Den) (b:=3232) r1346Bits r1346Scale (by decide) r1346S0N2708
#print axioms r1346
end HopfSpec.MixedReport.FrozenRows.RowBatch
