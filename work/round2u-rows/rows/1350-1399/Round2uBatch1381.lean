import Round2uBatch1381P0
import Round2uBatch1381P1
import Round2uBatch1381P2
import Round2uBatch1381P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1381S0N1536 : Budget r1381Packed 1381 r1381Den 0 1536 375 := @join r1381Packed 1381 r1381Den 0 768 768 48 327 r1381Part0 r1381Part1
private theorem r1381S1536N1172 : Budget r1381Packed 1381 r1381Den 1536 1172 1424 := @join r1381Packed 1381 r1381Den 1536 768 404 1399 25 r1381Part2 r1381Part3
private theorem r1381S0N2708 : Budget r1381Packed 1381 r1381Den 0 2708 1799 := @join r1381Packed 1381 r1381Den 0 1536 1172 375 1424 r1381S0N1536 r1381S1536N1172
theorem r1381 : (∑ j : Row, |coeff 1381 j|) ≤ 8/10^11 :=
  close_row 1381 (p:=r1381Packed) (d:=r1381Den) (b:=1799) r1381Bits r1381Scale (by decide) r1381S0N2708
#print axioms r1381
end HopfSpec.MixedReport.FrozenRows.RowBatch
