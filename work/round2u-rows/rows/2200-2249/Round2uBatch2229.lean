import Round2uBatch2229P0
import Round2uBatch2229P1
import Round2uBatch2229P2
import Round2uBatch2229P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2229S0N1536 : Budget r2229Packed 2229 r2229Den 0 1536 96 := @join r2229Packed 2229 r2229Den 0 768 768 48 48 r2229Part0 r2229Part1
private theorem r2229S1536N1172 : Budget r2229Packed 2229 r2229Den 1536 1172 164 := @join r2229Packed 2229 r2229Den 1536 768 404 129 35 r2229Part2 r2229Part3
private theorem r2229S0N2708 : Budget r2229Packed 2229 r2229Den 0 2708 260 := @join r2229Packed 2229 r2229Den 0 1536 1172 96 164 r2229S0N1536 r2229S1536N1172
theorem r2229 : (∑ j : Row, |coeff 2229 j|) ≤ 8/10^11 :=
  close_row 2229 (p:=r2229Packed) (d:=r2229Den) (b:=260) r2229Bits r2229Scale (by decide) r2229S0N2708
#print axioms r2229
end HopfSpec.MixedReport.FrozenRows.RowBatch
