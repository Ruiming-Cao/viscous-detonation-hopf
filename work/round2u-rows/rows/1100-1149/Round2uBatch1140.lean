import Round2uBatch1140P0
import Round2uBatch1140P1
import Round2uBatch1140P2
import Round2uBatch1140P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1140S0N1536 : Budget r1140Packed 1140 r1140Den 0 1536 382 := @join r1140Packed 1140 r1140Den 0 768 768 48 334 r1140Part0 r1140Part1
private theorem r1140S1536N1172 : Budget r1140Packed 1140 r1140Den 1536 1172 623 := @join r1140Packed 1140 r1140Den 1536 768 404 598 25 r1140Part2 r1140Part3
private theorem r1140S0N2708 : Budget r1140Packed 1140 r1140Den 0 2708 1005 := @join r1140Packed 1140 r1140Den 0 1536 1172 382 623 r1140S0N1536 r1140S1536N1172
theorem r1140 : (∑ j : Row, |coeff 1140 j|) ≤ 8/10^11 :=
  close_row 1140 (p:=r1140Packed) (d:=r1140Den) (b:=1005) r1140Bits r1140Scale (by decide) r1140S0N2708
#print axioms r1140
end HopfSpec.MixedReport.FrozenRows.RowBatch
