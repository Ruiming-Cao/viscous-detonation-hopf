import Round2uBatch0367P0
import Round2uBatch0367P1
import Round2uBatch0367P2
import Round2uBatch0367P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0367S0N1536 : Budget r0367Packed 367 r0367Den 0 1536 1215 := @join r0367Packed 367 r0367Den 0 768 768 447 768 r0367Part0 r0367Part1
private theorem r0367S1536N1172 : Budget r0367Packed 367 r0367Den 1536 1172 771 := @join r0367Packed 367 r0367Den 1536 768 404 746 25 r0367Part2 r0367Part3
private theorem r0367S0N2708 : Budget r0367Packed 367 r0367Den 0 2708 1986 := @join r0367Packed 367 r0367Den 0 1536 1172 1215 771 r0367S0N1536 r0367S1536N1172
theorem r0367 : (∑ j : Row, |coeff 367 j|) ≤ 8/10^11 :=
  close_row 367 (p:=r0367Packed) (d:=r0367Den) (b:=1986) r0367Bits r0367Scale (by decide) r0367S0N2708
#print axioms r0367
end HopfSpec.MixedReport.FrozenRows.RowBatch
