import Round2uBatch1594P0
import Round2uBatch1594P1
import Round2uBatch1594P2
import Round2uBatch1594P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1594S0N1536 : Budget r1594Packed 1594 r1594Den 0 1536 96 := @join r1594Packed 1594 r1594Den 0 768 768 48 48 r1594Part0 r1594Part1
private theorem r1594S1536N1172 : Budget r1594Packed 1594 r1594Den 1536 1172 2179 := @join r1594Packed 1594 r1594Den 1536 768 404 2153 26 r1594Part2 r1594Part3
private theorem r1594S0N2708 : Budget r1594Packed 1594 r1594Den 0 2708 2275 := @join r1594Packed 1594 r1594Den 0 1536 1172 96 2179 r1594S0N1536 r1594S1536N1172
theorem r1594 : (∑ j : Row, |coeff 1594 j|) ≤ 8/10^11 :=
  close_row 1594 (p:=r1594Packed) (d:=r1594Den) (b:=2275) r1594Bits r1594Scale (by decide) r1594S0N2708
#print axioms r1594
end HopfSpec.MixedReport.FrozenRows.RowBatch
