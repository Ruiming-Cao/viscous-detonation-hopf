import Round2uBatch1089P0
import Round2uBatch1089P1
import Round2uBatch1089P2
import Round2uBatch1089P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1089S0N1536 : Budget r1089Packed 1089 r1089Den 0 1536 981 := @join r1089Packed 1089 r1089Den 0 768 768 48 933 r1089Part0 r1089Part1
private theorem r1089S1536N1172 : Budget r1089Packed 1089 r1089Den 1536 1172 1479 := @join r1089Packed 1089 r1089Den 1536 768 404 1454 25 r1089Part2 r1089Part3
private theorem r1089S0N2708 : Budget r1089Packed 1089 r1089Den 0 2708 2460 := @join r1089Packed 1089 r1089Den 0 1536 1172 981 1479 r1089S0N1536 r1089S1536N1172
theorem r1089 : (∑ j : Row, |coeff 1089 j|) ≤ 8/10^11 :=
  close_row 1089 (p:=r1089Packed) (d:=r1089Den) (b:=2460) r1089Bits r1089Scale (by decide) r1089S0N2708
#print axioms r1089
end HopfSpec.MixedReport.FrozenRows.RowBatch
