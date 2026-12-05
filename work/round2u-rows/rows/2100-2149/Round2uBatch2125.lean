import Round2uBatch2125P0
import Round2uBatch2125P1
import Round2uBatch2125P2
import Round2uBatch2125P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2125S0N1536 : Budget r2125Packed 2125 r2125Den 0 1536 96 := @join r2125Packed 2125 r2125Den 0 768 768 48 48 r2125Part0 r2125Part1
private theorem r2125S1536N1172 : Budget r2125Packed 2125 r2125Den 1536 1172 254 := @join r2125Packed 2125 r2125Den 1536 768 404 229 25 r2125Part2 r2125Part3
private theorem r2125S0N2708 : Budget r2125Packed 2125 r2125Den 0 2708 350 := @join r2125Packed 2125 r2125Den 0 1536 1172 96 254 r2125S0N1536 r2125S1536N1172
theorem r2125 : (∑ j : Row, |coeff 2125 j|) ≤ 8/10^11 :=
  close_row 2125 (p:=r2125Packed) (d:=r2125Den) (b:=350) r2125Bits r2125Scale (by decide) r2125S0N2708
#print axioms r2125
end HopfSpec.MixedReport.FrozenRows.RowBatch
