import Round2uBatch2568P0
import Round2uBatch2568P1
import Round2uBatch2568P2
import Round2uBatch2568P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2568S0N1536 : Budget r2568Packed 2568 r2568Den 0 1536 96 := @join r2568Packed 2568 r2568Den 0 768 768 48 48 r2568Part0 r2568Part1
private theorem r2568S1536N1172 : Budget r2568Packed 2568 r2568Den 1536 1172 719 := @join r2568Packed 2568 r2568Den 1536 768 404 48 671 r2568Part2 r2568Part3
private theorem r2568S0N2708 : Budget r2568Packed 2568 r2568Den 0 2708 815 := @join r2568Packed 2568 r2568Den 0 1536 1172 96 719 r2568S0N1536 r2568S1536N1172
theorem r2568 : (∑ j : Row, |coeff 2568 j|) ≤ 8/10^11 :=
  close_row 2568 (p:=r2568Packed) (d:=r2568Den) (b:=815) r2568Bits r2568Scale (by decide) r2568S0N2708
#print axioms r2568
end HopfSpec.MixedReport.FrozenRows.RowBatch
