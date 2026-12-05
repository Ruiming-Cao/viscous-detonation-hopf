import Round2uBatch1245P0
import Round2uBatch1245P1
import Round2uBatch1245P2
import Round2uBatch1245P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1245S0N1536 : Budget r1245Packed 1245 r1245Den 0 1536 708 := @join r1245Packed 1245 r1245Den 0 768 768 48 660 r1245Part0 r1245Part1
private theorem r1245S1536N1172 : Budget r1245Packed 1245 r1245Den 1536 1172 1453 := @join r1245Packed 1245 r1245Den 1536 768 404 1428 25 r1245Part2 r1245Part3
private theorem r1245S0N2708 : Budget r1245Packed 1245 r1245Den 0 2708 2161 := @join r1245Packed 1245 r1245Den 0 1536 1172 708 1453 r1245S0N1536 r1245S1536N1172
theorem r1245 : (∑ j : Row, |coeff 1245 j|) ≤ 8/10^11 :=
  close_row 1245 (p:=r1245Packed) (d:=r1245Den) (b:=2161) r1245Bits r1245Scale (by decide) r1245S0N2708
#print axioms r1245
end HopfSpec.MixedReport.FrozenRows.RowBatch
