import Round2uBatch1656P0
import Round2uBatch1656P1
import Round2uBatch1656P2
import Round2uBatch1656P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1656S0N1536 : Budget r1656Packed 1656 r1656Den 0 1536 96 := @join r1656Packed 1656 r1656Den 0 768 768 48 48 r1656Part0 r1656Part1
private theorem r1656S1536N1172 : Budget r1656Packed 1656 r1656Den 1536 1172 507 := @join r1656Packed 1656 r1656Den 1536 768 404 482 25 r1656Part2 r1656Part3
private theorem r1656S0N2708 : Budget r1656Packed 1656 r1656Den 0 2708 603 := @join r1656Packed 1656 r1656Den 0 1536 1172 96 507 r1656S0N1536 r1656S1536N1172
theorem r1656 : (∑ j : Row, |coeff 1656 j|) ≤ 8/10^11 :=
  close_row 1656 (p:=r1656Packed) (d:=r1656Den) (b:=603) r1656Bits r1656Scale (by decide) r1656S0N2708
#print axioms r1656
end HopfSpec.MixedReport.FrozenRows.RowBatch
