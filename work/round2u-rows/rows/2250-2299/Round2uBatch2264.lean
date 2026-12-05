import Round2uBatch2264P0
import Round2uBatch2264P1
import Round2uBatch2264P2
import Round2uBatch2264P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2264S0N1536 : Budget r2264Packed 2264 r2264Den 0 1536 96 := @join r2264Packed 2264 r2264Den 0 768 768 48 48 r2264Part0 r2264Part1
private theorem r2264S1536N1172 : Budget r2264Packed 2264 r2264Den 1536 1172 104 := @join r2264Packed 2264 r2264Den 1536 768 404 67 37 r2264Part2 r2264Part3
private theorem r2264S0N2708 : Budget r2264Packed 2264 r2264Den 0 2708 200 := @join r2264Packed 2264 r2264Den 0 1536 1172 96 104 r2264S0N1536 r2264S1536N1172
theorem r2264 : (∑ j : Row, |coeff 2264 j|) ≤ 8/10^11 :=
  close_row 2264 (p:=r2264Packed) (d:=r2264Den) (b:=200) r2264Bits r2264Scale (by decide) r2264S0N2708
#print axioms r2264
end HopfSpec.MixedReport.FrozenRows.RowBatch
