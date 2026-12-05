import Round2uBatch1257P0
import Round2uBatch1257P1
import Round2uBatch1257P2
import Round2uBatch1257P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1257S0N1536 : Budget r1257Packed 1257 r1257Den 0 1536 725 := @join r1257Packed 1257 r1257Den 0 768 768 48 677 r1257Part0 r1257Part1
private theorem r1257S1536N1172 : Budget r1257Packed 1257 r1257Den 1536 1172 1426 := @join r1257Packed 1257 r1257Den 1536 768 404 1401 25 r1257Part2 r1257Part3
private theorem r1257S0N2708 : Budget r1257Packed 1257 r1257Den 0 2708 2151 := @join r1257Packed 1257 r1257Den 0 1536 1172 725 1426 r1257S0N1536 r1257S1536N1172
theorem r1257 : (∑ j : Row, |coeff 1257 j|) ≤ 8/10^11 :=
  close_row 1257 (p:=r1257Packed) (d:=r1257Den) (b:=2151) r1257Bits r1257Scale (by decide) r1257S0N2708
#print axioms r1257
end HopfSpec.MixedReport.FrozenRows.RowBatch
