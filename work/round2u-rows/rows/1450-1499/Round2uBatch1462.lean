import Round2uBatch1462P0
import Round2uBatch1462P1
import Round2uBatch1462P2
import Round2uBatch1462P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1462S0N1536 : Budget r1462Packed 1462 r1462Den 0 1536 350 := @join r1462Packed 1462 r1462Den 0 768 768 48 302 r1462Part0 r1462Part1
private theorem r1462S1536N1172 : Budget r1462Packed 1462 r1462Den 1536 1172 2329 := @join r1462Packed 1462 r1462Den 1536 768 404 2303 26 r1462Part2 r1462Part3
private theorem r1462S0N2708 : Budget r1462Packed 1462 r1462Den 0 2708 2679 := @join r1462Packed 1462 r1462Den 0 1536 1172 350 2329 r1462S0N1536 r1462S1536N1172
theorem r1462 : (∑ j : Row, |coeff 1462 j|) ≤ 8/10^11 :=
  close_row 1462 (p:=r1462Packed) (d:=r1462Den) (b:=2679) r1462Bits r1462Scale (by decide) r1462S0N2708
#print axioms r1462
end HopfSpec.MixedReport.FrozenRows.RowBatch
