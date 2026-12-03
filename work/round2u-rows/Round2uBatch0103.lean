import Round2uBatch0103P0
import Round2uBatch0103P1
import Round2uBatch0103P2
import Round2uBatch0103P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0103S0N1536 : Budget r0103Packed 103 r0103Den 0 1536 1439 := @join r0103Packed 103 r0103Den 0 768 768 684 755 r0103Part0 r0103Part1
private theorem r0103S1536N1172 : Budget r0103Packed 103 r0103Den 1536 1172 752 := @join r0103Packed 103 r0103Den 1536 768 404 727 25 r0103Part2 r0103Part3
private theorem r0103S0N2708 : Budget r0103Packed 103 r0103Den 0 2708 2191 := @join r0103Packed 103 r0103Den 0 1536 1172 1439 752 r0103S0N1536 r0103S1536N1172
theorem r0103 : (∑ j : Row, |coeff 103 j|) ≤ 8/10^11 :=
  close_row 103 (p:=r0103Packed) (d:=r0103Den) (b:=2191) r0103Bits r0103Scale (by decide) r0103S0N2708
#print axioms r0103
end HopfSpec.MixedReport.FrozenRows.RowBatch
