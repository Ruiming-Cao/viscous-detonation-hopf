import Round2uBatch1499P0
import Round2uBatch1499P1
import Round2uBatch1499P2
import Round2uBatch1499P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1499S0N1536 : Budget r1499Packed 1499 r1499Den 0 1536 159 := @join r1499Packed 1499 r1499Den 0 768 768 48 111 r1499Part0 r1499Part1
private theorem r1499S1536N1172 : Budget r1499Packed 1499 r1499Den 1536 1172 842 := @join r1499Packed 1499 r1499Den 1536 768 404 817 25 r1499Part2 r1499Part3
private theorem r1499S0N2708 : Budget r1499Packed 1499 r1499Den 0 2708 1001 := @join r1499Packed 1499 r1499Den 0 1536 1172 159 842 r1499S0N1536 r1499S1536N1172
theorem r1499 : (∑ j : Row, |coeff 1499 j|) ≤ 8/10^11 :=
  close_row 1499 (p:=r1499Packed) (d:=r1499Den) (b:=1001) r1499Bits r1499Scale (by decide) r1499S0N2708
#print axioms r1499
end HopfSpec.MixedReport.FrozenRows.RowBatch
