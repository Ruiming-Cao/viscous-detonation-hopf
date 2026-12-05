import Round2uBatch2206P0
import Round2uBatch2206P1
import Round2uBatch2206P2
import Round2uBatch2206P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2206S0N1536 : Budget r2206Packed 2206 r2206Den 0 1536 96 := @join r2206Packed 2206 r2206Den 0 768 768 48 48 r2206Part0 r2206Part1
private theorem r2206S1536N1172 : Budget r2206Packed 2206 r2206Den 1536 1172 230 := @join r2206Packed 2206 r2206Den 1536 768 404 194 36 r2206Part2 r2206Part3
private theorem r2206S0N2708 : Budget r2206Packed 2206 r2206Den 0 2708 326 := @join r2206Packed 2206 r2206Den 0 1536 1172 96 230 r2206S0N1536 r2206S1536N1172
theorem r2206 : (∑ j : Row, |coeff 2206 j|) ≤ 8/10^11 :=
  close_row 2206 (p:=r2206Packed) (d:=r2206Den) (b:=326) r2206Bits r2206Scale (by decide) r2206S0N2708
#print axioms r2206
end HopfSpec.MixedReport.FrozenRows.RowBatch
