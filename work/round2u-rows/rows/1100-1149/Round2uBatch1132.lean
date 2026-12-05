import Round2uBatch1132P0
import Round2uBatch1132P1
import Round2uBatch1132P2
import Round2uBatch1132P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1132S0N1536 : Budget r1132Packed 1132 r1132Den 0 1536 403 := @join r1132Packed 1132 r1132Den 0 768 768 48 355 r1132Part0 r1132Part1
private theorem r1132S1536N1172 : Budget r1132Packed 1132 r1132Den 1536 1172 621 := @join r1132Packed 1132 r1132Den 1536 768 404 596 25 r1132Part2 r1132Part3
private theorem r1132S0N2708 : Budget r1132Packed 1132 r1132Den 0 2708 1024 := @join r1132Packed 1132 r1132Den 0 1536 1172 403 621 r1132S0N1536 r1132S1536N1172
theorem r1132 : (∑ j : Row, |coeff 1132 j|) ≤ 8/10^11 :=
  close_row 1132 (p:=r1132Packed) (d:=r1132Den) (b:=1024) r1132Bits r1132Scale (by decide) r1132S0N2708
#print axioms r1132
end HopfSpec.MixedReport.FrozenRows.RowBatch
