import Round2uBatch1265P0
import Round2uBatch1265P1
import Round2uBatch1265P2
import Round2uBatch1265P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1265S0N1536 : Budget r1265Packed 1265 r1265Den 0 1536 597 := @join r1265Packed 1265 r1265Den 0 768 768 48 549 r1265Part0 r1265Part1
private theorem r1265S1536N1172 : Budget r1265Packed 1265 r1265Den 1536 1172 1411 := @join r1265Packed 1265 r1265Den 1536 768 404 1386 25 r1265Part2 r1265Part3
private theorem r1265S0N2708 : Budget r1265Packed 1265 r1265Den 0 2708 2008 := @join r1265Packed 1265 r1265Den 0 1536 1172 597 1411 r1265S0N1536 r1265S1536N1172
theorem r1265 : (∑ j : Row, |coeff 1265 j|) ≤ 8/10^11 :=
  close_row 1265 (p:=r1265Packed) (d:=r1265Den) (b:=2008) r1265Bits r1265Scale (by decide) r1265S0N2708
#print axioms r1265
end HopfSpec.MixedReport.FrozenRows.RowBatch
