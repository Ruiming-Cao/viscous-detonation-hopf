import Round2uBatch1437P0
import Round2uBatch1437P1
import Round2uBatch1437P2
import Round2uBatch1437P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1437S0N1536 : Budget r1437Packed 1437 r1437Den 0 1536 314 := @join r1437Packed 1437 r1437Den 0 768 768 48 266 r1437Part0 r1437Part1
private theorem r1437S1536N1172 : Budget r1437Packed 1437 r1437Den 1536 1172 1305 := @join r1437Packed 1437 r1437Den 1536 768 404 1280 25 r1437Part2 r1437Part3
private theorem r1437S0N2708 : Budget r1437Packed 1437 r1437Den 0 2708 1619 := @join r1437Packed 1437 r1437Den 0 1536 1172 314 1305 r1437S0N1536 r1437S1536N1172
theorem r1437 : (∑ j : Row, |coeff 1437 j|) ≤ 8/10^11 :=
  close_row 1437 (p:=r1437Packed) (d:=r1437Den) (b:=1619) r1437Bits r1437Scale (by decide) r1437S0N2708
#print axioms r1437
end HopfSpec.MixedReport.FrozenRows.RowBatch
