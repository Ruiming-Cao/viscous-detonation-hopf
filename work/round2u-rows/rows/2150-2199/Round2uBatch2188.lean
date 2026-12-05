import Round2uBatch2188P0
import Round2uBatch2188P1
import Round2uBatch2188P2
import Round2uBatch2188P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2188S0N1536 : Budget r2188Packed 2188 r2188Den 0 1536 96 := @join r2188Packed 2188 r2188Den 0 768 768 48 48 r2188Part0 r2188Part1
private theorem r2188S1536N1172 : Budget r2188Packed 2188 r2188Den 1536 1172 103 := @join r2188Packed 2188 r2188Den 1536 768 404 78 25 r2188Part2 r2188Part3
private theorem r2188S0N2708 : Budget r2188Packed 2188 r2188Den 0 2708 199 := @join r2188Packed 2188 r2188Den 0 1536 1172 96 103 r2188S0N1536 r2188S1536N1172
theorem r2188 : (∑ j : Row, |coeff 2188 j|) ≤ 8/10^11 :=
  close_row 2188 (p:=r2188Packed) (d:=r2188Den) (b:=199) r2188Bits r2188Scale (by decide) r2188S0N2708
#print axioms r2188
end HopfSpec.MixedReport.FrozenRows.RowBatch
