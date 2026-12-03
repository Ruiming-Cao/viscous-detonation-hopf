import Round2uBatch0114P0
import Round2uBatch0114P1
import Round2uBatch0114P2
import Round2uBatch0114P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0114S0N1536 : Budget r0114Packed 114 r0114Den 0 1536 4250 := @join r0114Packed 114 r0114Den 0 768 768 1991 2259 r0114Part0 r0114Part1
private theorem r0114S1536N1172 : Budget r0114Packed 114 r0114Den 1536 1172 2301 := @join r0114Packed 114 r0114Den 1536 768 404 2276 25 r0114Part2 r0114Part3
private theorem r0114S0N2708 : Budget r0114Packed 114 r0114Den 0 2708 6551 := @join r0114Packed 114 r0114Den 0 1536 1172 4250 2301 r0114S0N1536 r0114S1536N1172
theorem r0114 : (∑ j : Row, |coeff 114 j|) ≤ 8/10^11 :=
  close_row 114 (p:=r0114Packed) (d:=r0114Den) (b:=6551) r0114Bits r0114Scale (by decide) r0114S0N2708
#print axioms r0114
end HopfSpec.MixedReport.FrozenRows.RowBatch
