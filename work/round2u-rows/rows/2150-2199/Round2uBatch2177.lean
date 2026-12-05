import Round2uBatch2177P0
import Round2uBatch2177P1
import Round2uBatch2177P2
import Round2uBatch2177P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2177S0N1536 : Budget r2177Packed 2177 r2177Den 0 1536 96 := @join r2177Packed 2177 r2177Den 0 768 768 48 48 r2177Part0 r2177Part1
private theorem r2177S1536N1172 : Budget r2177Packed 2177 r2177Den 1536 1172 161 := @join r2177Packed 2177 r2177Den 1536 768 404 136 25 r2177Part2 r2177Part3
private theorem r2177S0N2708 : Budget r2177Packed 2177 r2177Den 0 2708 257 := @join r2177Packed 2177 r2177Den 0 1536 1172 96 161 r2177S0N1536 r2177S1536N1172
theorem r2177 : (∑ j : Row, |coeff 2177 j|) ≤ 8/10^11 :=
  close_row 2177 (p:=r2177Packed) (d:=r2177Den) (b:=257) r2177Bits r2177Scale (by decide) r2177S0N2708
#print axioms r2177
end HopfSpec.MixedReport.FrozenRows.RowBatch
