import Round2uBatch2069P0
import Round2uBatch2069P1
import Round2uBatch2069P2
import Round2uBatch2069P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2069S0N1536 : Budget r2069Packed 2069 r2069Den 0 1536 96 := @join r2069Packed 2069 r2069Den 0 768 768 48 48 r2069Part0 r2069Part1
private theorem r2069S1536N1172 : Budget r2069Packed 2069 r2069Den 1536 1172 334 := @join r2069Packed 2069 r2069Den 1536 768 404 309 25 r2069Part2 r2069Part3
private theorem r2069S0N2708 : Budget r2069Packed 2069 r2069Den 0 2708 430 := @join r2069Packed 2069 r2069Den 0 1536 1172 96 334 r2069S0N1536 r2069S1536N1172
theorem r2069 : (∑ j : Row, |coeff 2069 j|) ≤ 8/10^11 :=
  close_row 2069 (p:=r2069Packed) (d:=r2069Den) (b:=430) r2069Bits r2069Scale (by decide) r2069S0N2708
#print axioms r2069
end HopfSpec.MixedReport.FrozenRows.RowBatch
