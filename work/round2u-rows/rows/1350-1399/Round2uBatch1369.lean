import Round2uBatch1369P0
import Round2uBatch1369P1
import Round2uBatch1369P2
import Round2uBatch1369P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1369S0N1536 : Budget r1369Packed 1369 r1369Den 0 1536 404 := @join r1369Packed 1369 r1369Den 0 768 768 48 356 r1369Part0 r1369Part1
private theorem r1369S1536N1172 : Budget r1369Packed 1369 r1369Den 1536 1172 1379 := @join r1369Packed 1369 r1369Den 1536 768 404 1354 25 r1369Part2 r1369Part3
private theorem r1369S0N2708 : Budget r1369Packed 1369 r1369Den 0 2708 1783 := @join r1369Packed 1369 r1369Den 0 1536 1172 404 1379 r1369S0N1536 r1369S1536N1172
theorem r1369 : (∑ j : Row, |coeff 1369 j|) ≤ 8/10^11 :=
  close_row 1369 (p:=r1369Packed) (d:=r1369Den) (b:=1783) r1369Bits r1369Scale (by decide) r1369S0N2708
#print axioms r1369
end HopfSpec.MixedReport.FrozenRows.RowBatch
