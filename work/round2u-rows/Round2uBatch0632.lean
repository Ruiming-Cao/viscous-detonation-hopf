import Round2uBatch0632P0
import Round2uBatch0632P1
import Round2uBatch0632P2
import Round2uBatch0632P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0632S0N1536 : Budget r0632Packed 632 r0632Den 0 1536 738 := @join r0632Packed 632 r0632Den 0 768 768 142 596 r0632Part0 r0632Part1
private theorem r0632S1536N1172 : Budget r0632Packed 632 r0632Den 1536 1172 632 := @join r0632Packed 632 r0632Den 1536 768 404 607 25 r0632Part2 r0632Part3
private theorem r0632S0N2708 : Budget r0632Packed 632 r0632Den 0 2708 1370 := @join r0632Packed 632 r0632Den 0 1536 1172 738 632 r0632S0N1536 r0632S1536N1172
theorem r0632 : (∑ j : Row, |coeff 632 j|) ≤ 8/10^11 :=
  close_row 632 (p:=r0632Packed) (d:=r0632Den) (b:=1370) r0632Bits r0632Scale (by decide) r0632S0N2708
#print axioms r0632
end HopfSpec.MixedReport.FrozenRows.RowBatch
