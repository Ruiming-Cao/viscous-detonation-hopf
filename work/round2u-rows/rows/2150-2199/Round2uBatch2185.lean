import Round2uBatch2185P0
import Round2uBatch2185P1
import Round2uBatch2185P2
import Round2uBatch2185P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2185S0N1536 : Budget r2185Packed 2185 r2185Den 0 1536 96 := @join r2185Packed 2185 r2185Den 0 768 768 48 48 r2185Part0 r2185Part1
private theorem r2185S1536N1172 : Budget r2185Packed 2185 r2185Den 1536 1172 179 := @join r2185Packed 2185 r2185Den 1536 768 404 154 25 r2185Part2 r2185Part3
private theorem r2185S0N2708 : Budget r2185Packed 2185 r2185Den 0 2708 275 := @join r2185Packed 2185 r2185Den 0 1536 1172 96 179 r2185S0N1536 r2185S1536N1172
theorem r2185 : (∑ j : Row, |coeff 2185 j|) ≤ 8/10^11 :=
  close_row 2185 (p:=r2185Packed) (d:=r2185Den) (b:=275) r2185Bits r2185Scale (by decide) r2185S0N2708
#print axioms r2185
end HopfSpec.MixedReport.FrozenRows.RowBatch
