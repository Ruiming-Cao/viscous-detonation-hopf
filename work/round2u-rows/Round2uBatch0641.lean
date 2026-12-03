import Round2uBatch0641P0
import Round2uBatch0641P1
import Round2uBatch0641P2
import Round2uBatch0641P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0641S0N1536 : Budget r0641Packed 641 r0641Den 0 1536 1556 := @join r0641Packed 641 r0641Den 0 768 768 268 1288 r0641Part0 r0641Part1
private theorem r0641S1536N1172 : Budget r0641Packed 641 r0641Den 1536 1172 1312 := @join r0641Packed 641 r0641Den 1536 768 404 1287 25 r0641Part2 r0641Part3
private theorem r0641S0N2708 : Budget r0641Packed 641 r0641Den 0 2708 2868 := @join r0641Packed 641 r0641Den 0 1536 1172 1556 1312 r0641S0N1536 r0641S1536N1172
theorem r0641 : (∑ j : Row, |coeff 641 j|) ≤ 8/10^11 :=
  close_row 641 (p:=r0641Packed) (d:=r0641Den) (b:=2868) r0641Bits r0641Scale (by decide) r0641S0N2708
#print axioms r0641
end HopfSpec.MixedReport.FrozenRows.RowBatch
