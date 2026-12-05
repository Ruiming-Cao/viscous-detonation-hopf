import Round2uBatch2555P0
import Round2uBatch2555P1
import Round2uBatch2555P2
import Round2uBatch2555P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2555S0N1536 : Budget r2555Packed 2555 r2555Den 0 1536 96 := @join r2555Packed 2555 r2555Den 0 768 768 48 48 r2555Part0 r2555Part1
private theorem r2555S1536N1172 : Budget r2555Packed 2555 r2555Den 1536 1172 719 := @join r2555Packed 2555 r2555Den 1536 768 404 48 671 r2555Part2 r2555Part3
private theorem r2555S0N2708 : Budget r2555Packed 2555 r2555Den 0 2708 815 := @join r2555Packed 2555 r2555Den 0 1536 1172 96 719 r2555S0N1536 r2555S1536N1172
theorem r2555 : (∑ j : Row, |coeff 2555 j|) ≤ 8/10^11 :=
  close_row 2555 (p:=r2555Packed) (d:=r2555Den) (b:=815) r2555Bits r2555Scale (by decide) r2555S0N2708
#print axioms r2555
end HopfSpec.MixedReport.FrozenRows.RowBatch
