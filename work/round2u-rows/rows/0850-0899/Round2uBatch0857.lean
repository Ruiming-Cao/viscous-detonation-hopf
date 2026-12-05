import Round2uBatch0857P0
import Round2uBatch0857P1
import Round2uBatch0857P2
import Round2uBatch0857P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0857S0N1536 : Budget r0857Packed 857 r0857Den 0 1536 1271 := @join r0857Packed 857 r0857Den 0 768 768 48 1223 r0857Part0 r0857Part1
private theorem r0857S1536N1172 : Budget r0857Packed 857 r0857Den 1536 1172 1316 := @join r0857Packed 857 r0857Den 1536 768 404 1291 25 r0857Part2 r0857Part3
private theorem r0857S0N2708 : Budget r0857Packed 857 r0857Den 0 2708 2587 := @join r0857Packed 857 r0857Den 0 1536 1172 1271 1316 r0857S0N1536 r0857S1536N1172
theorem r0857 : (∑ j : Row, |coeff 857 j|) ≤ 8/10^11 :=
  close_row 857 (p:=r0857Packed) (d:=r0857Den) (b:=2587) r0857Bits r0857Scale (by decide) r0857S0N2708
#print axioms r0857
end HopfSpec.MixedReport.FrozenRows.RowBatch
