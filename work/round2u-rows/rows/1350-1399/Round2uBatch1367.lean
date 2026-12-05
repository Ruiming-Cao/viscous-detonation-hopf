import Round2uBatch1367P0
import Round2uBatch1367P1
import Round2uBatch1367P2
import Round2uBatch1367P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1367S0N1536 : Budget r1367Packed 1367 r1367Den 0 1536 308 := @join r1367Packed 1367 r1367Den 0 768 768 48 260 r1367Part0 r1367Part1
private theorem r1367S1536N1172 : Budget r1367Packed 1367 r1367Den 1536 1172 755 := @join r1367Packed 1367 r1367Den 1536 768 404 730 25 r1367Part2 r1367Part3
private theorem r1367S0N2708 : Budget r1367Packed 1367 r1367Den 0 2708 1063 := @join r1367Packed 1367 r1367Den 0 1536 1172 308 755 r1367S0N1536 r1367S1536N1172
theorem r1367 : (∑ j : Row, |coeff 1367 j|) ≤ 8/10^11 :=
  close_row 1367 (p:=r1367Packed) (d:=r1367Den) (b:=1063) r1367Bits r1367Scale (by decide) r1367S0N2708
#print axioms r1367
end HopfSpec.MixedReport.FrozenRows.RowBatch
