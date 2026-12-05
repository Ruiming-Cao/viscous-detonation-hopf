import Round2uBatch2641P0
import Round2uBatch2641P1
import Round2uBatch2641P2
import Round2uBatch2641P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2641S0N1536 : Budget r2641Packed 2641 r2641Den 0 1536 96 := @join r2641Packed 2641 r2641Den 0 768 768 48 48 r2641Part0 r2641Part1
private theorem r2641S1536N1172 : Budget r2641Packed 2641 r2641Den 1536 1172 1401 := @join r2641Packed 2641 r2641Den 1536 768 404 48 1353 r2641Part2 r2641Part3
private theorem r2641S0N2708 : Budget r2641Packed 2641 r2641Den 0 2708 1497 := @join r2641Packed 2641 r2641Den 0 1536 1172 96 1401 r2641S0N1536 r2641S1536N1172
theorem r2641 : (∑ j : Row, |coeff 2641 j|) ≤ 8/10^11 :=
  close_row 2641 (p:=r2641Packed) (d:=r2641Den) (b:=1497) r2641Bits r2641Scale (by decide) r2641S0N2708
#print axioms r2641
end HopfSpec.MixedReport.FrozenRows.RowBatch
