import Round2uBatch0186P0
import Round2uBatch0186P1
import Round2uBatch0186P2
import Round2uBatch0186P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0186S0N1536 : Budget r0186Packed 186 r0186Den 0 1536 4184 := @join r0186Packed 186 r0186Den 0 768 768 1806 2378 r0186Part0 r0186Part1
private theorem r0186S1536N1172 : Budget r0186Packed 186 r0186Den 1536 1172 2250 := @join r0186Packed 186 r0186Den 1536 768 404 2225 25 r0186Part2 r0186Part3
private theorem r0186S0N2708 : Budget r0186Packed 186 r0186Den 0 2708 6434 := @join r0186Packed 186 r0186Den 0 1536 1172 4184 2250 r0186S0N1536 r0186S1536N1172
theorem r0186 : (∑ j : Row, |coeff 186 j|) ≤ 8/10^11 :=
  close_row 186 (p:=r0186Packed) (d:=r0186Den) (b:=6434) r0186Bits r0186Scale (by decide) r0186S0N2708
#print axioms r0186
end HopfSpec.MixedReport.FrozenRows.RowBatch
