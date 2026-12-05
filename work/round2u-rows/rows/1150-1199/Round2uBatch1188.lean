import Round2uBatch1188P0
import Round2uBatch1188P1
import Round2uBatch1188P2
import Round2uBatch1188P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1188S0N1536 : Budget r1188Packed 1188 r1188Den 0 1536 362 := @join r1188Packed 1188 r1188Den 0 768 768 48 314 r1188Part0 r1188Part1
private theorem r1188S1536N1172 : Budget r1188Packed 1188 r1188Den 1536 1172 646 := @join r1188Packed 1188 r1188Den 1536 768 404 621 25 r1188Part2 r1188Part3
private theorem r1188S0N2708 : Budget r1188Packed 1188 r1188Den 0 2708 1008 := @join r1188Packed 1188 r1188Den 0 1536 1172 362 646 r1188S0N1536 r1188S1536N1172
theorem r1188 : (∑ j : Row, |coeff 1188 j|) ≤ 8/10^11 :=
  close_row 1188 (p:=r1188Packed) (d:=r1188Den) (b:=1008) r1188Bits r1188Scale (by decide) r1188S0N2708
#print axioms r1188
end HopfSpec.MixedReport.FrozenRows.RowBatch
