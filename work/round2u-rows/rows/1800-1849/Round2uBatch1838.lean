import Round2uBatch1838P0
import Round2uBatch1838P1
import Round2uBatch1838P2
import Round2uBatch1838P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1838S0N1536 : Budget r1838Packed 1838 r1838Den 0 1536 96 := @join r1838Packed 1838 r1838Den 0 768 768 48 48 r1838Part0 r1838Part1
private theorem r1838S1536N1172 : Budget r1838Packed 1838 r1838Den 1536 1172 1222 := @join r1838Packed 1838 r1838Den 1536 768 404 1197 25 r1838Part2 r1838Part3
private theorem r1838S0N2708 : Budget r1838Packed 1838 r1838Den 0 2708 1318 := @join r1838Packed 1838 r1838Den 0 1536 1172 96 1222 r1838S0N1536 r1838S1536N1172
theorem r1838 : (∑ j : Row, |coeff 1838 j|) ≤ 8/10^11 :=
  close_row 1838 (p:=r1838Packed) (d:=r1838Den) (b:=1318) r1838Bits r1838Scale (by decide) r1838S0N2708
#print axioms r1838
end HopfSpec.MixedReport.FrozenRows.RowBatch
