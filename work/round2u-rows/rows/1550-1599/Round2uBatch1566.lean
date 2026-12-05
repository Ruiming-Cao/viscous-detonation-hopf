import Round2uBatch1566P0
import Round2uBatch1566P1
import Round2uBatch1566P2
import Round2uBatch1566P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1566S0N1536 : Budget r1566Packed 1566 r1566Den 0 1536 96 := @join r1566Packed 1566 r1566Den 0 768 768 48 48 r1566Part0 r1566Part1
private theorem r1566S1536N1172 : Budget r1566Packed 1566 r1566Den 1536 1172 2522 := @join r1566Packed 1566 r1566Den 1536 768 404 2496 26 r1566Part2 r1566Part3
private theorem r1566S0N2708 : Budget r1566Packed 1566 r1566Den 0 2708 2618 := @join r1566Packed 1566 r1566Den 0 1536 1172 96 2522 r1566S0N1536 r1566S1536N1172
theorem r1566 : (∑ j : Row, |coeff 1566 j|) ≤ 8/10^11 :=
  close_row 1566 (p:=r1566Packed) (d:=r1566Den) (b:=2618) r1566Bits r1566Scale (by decide) r1566S0N2708
#print axioms r1566
end HopfSpec.MixedReport.FrozenRows.RowBatch
