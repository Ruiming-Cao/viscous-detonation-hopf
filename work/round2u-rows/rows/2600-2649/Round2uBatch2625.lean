import Round2uBatch2625P0
import Round2uBatch2625P1
import Round2uBatch2625P2
import Round2uBatch2625P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2625S0N1536 : Budget r2625Packed 2625 r2625Den 0 1536 96 := @join r2625Packed 2625 r2625Den 0 768 768 48 48 r2625Part0 r2625Part1
private theorem r2625S1536N1172 : Budget r2625Packed 2625 r2625Den 1536 1172 1703 := @join r2625Packed 2625 r2625Den 1536 768 404 48 1655 r2625Part2 r2625Part3
private theorem r2625S0N2708 : Budget r2625Packed 2625 r2625Den 0 2708 1799 := @join r2625Packed 2625 r2625Den 0 1536 1172 96 1703 r2625S0N1536 r2625S1536N1172
theorem r2625 : (∑ j : Row, |coeff 2625 j|) ≤ 8/10^11 :=
  close_row 2625 (p:=r2625Packed) (d:=r2625Den) (b:=1799) r2625Bits r2625Scale (by decide) r2625S0N2708
#print axioms r2625
end HopfSpec.MixedReport.FrozenRows.RowBatch
