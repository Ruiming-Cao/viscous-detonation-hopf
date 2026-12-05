import Round2uBatch1541P0
import Round2uBatch1541P1
import Round2uBatch1541P2
import Round2uBatch1541P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1541S0N1536 : Budget r1541Packed 1541 r1541Den 0 1536 101 := @join r1541Packed 1541 r1541Den 0 768 768 48 53 r1541Part0 r1541Part1
private theorem r1541S1536N1172 : Budget r1541Packed 1541 r1541Den 1536 1172 1404 := @join r1541Packed 1541 r1541Den 1536 768 404 1379 25 r1541Part2 r1541Part3
private theorem r1541S0N2708 : Budget r1541Packed 1541 r1541Den 0 2708 1505 := @join r1541Packed 1541 r1541Den 0 1536 1172 101 1404 r1541S0N1536 r1541S1536N1172
theorem r1541 : (∑ j : Row, |coeff 1541 j|) ≤ 8/10^11 :=
  close_row 1541 (p:=r1541Packed) (d:=r1541Den) (b:=1505) r1541Bits r1541Scale (by decide) r1541S0N2708
#print axioms r1541
end HopfSpec.MixedReport.FrozenRows.RowBatch
