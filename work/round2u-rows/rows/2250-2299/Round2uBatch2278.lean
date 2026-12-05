import Round2uBatch2278P0
import Round2uBatch2278P1
import Round2uBatch2278P2
import Round2uBatch2278P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2278S0N1536 : Budget r2278Packed 2278 r2278Den 0 1536 96 := @join r2278Packed 2278 r2278Den 0 768 768 48 48 r2278Part0 r2278Part1
private theorem r2278S1536N1172 : Budget r2278Packed 2278 r2278Den 1536 1172 300 := @join r2278Packed 2278 r2278Den 1536 768 404 159 141 r2278Part2 r2278Part3
private theorem r2278S0N2708 : Budget r2278Packed 2278 r2278Den 0 2708 396 := @join r2278Packed 2278 r2278Den 0 1536 1172 96 300 r2278S0N1536 r2278S1536N1172
theorem r2278 : (∑ j : Row, |coeff 2278 j|) ≤ 8/10^11 :=
  close_row 2278 (p:=r2278Packed) (d:=r2278Den) (b:=396) r2278Bits r2278Scale (by decide) r2278S0N2708
#print axioms r2278
end HopfSpec.MixedReport.FrozenRows.RowBatch
