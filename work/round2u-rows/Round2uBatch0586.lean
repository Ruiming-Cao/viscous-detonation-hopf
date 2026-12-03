import Round2uBatch0586P0
import Round2uBatch0586P1
import Round2uBatch0586P2
import Round2uBatch0586P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0586S0N1536 : Budget r0586Packed 586 r0586Den 0 1536 2895 := @join r0586Packed 586 r0586Den 0 768 768 596 2299 r0586Part0 r0586Part1
private theorem r0586S1536N1172 : Budget r0586Packed 586 r0586Den 1536 1172 2489 := @join r0586Packed 586 r0586Den 1536 768 404 2464 25 r0586Part2 r0586Part3
private theorem r0586S0N2708 : Budget r0586Packed 586 r0586Den 0 2708 5384 := @join r0586Packed 586 r0586Den 0 1536 1172 2895 2489 r0586S0N1536 r0586S1536N1172
theorem r0586 : (∑ j : Row, |coeff 586 j|) ≤ 8/10^11 :=
  close_row 586 (p:=r0586Packed) (d:=r0586Den) (b:=5384) r0586Bits r0586Scale (by decide) r0586S0N2708
#print axioms r0586
end HopfSpec.MixedReport.FrozenRows.RowBatch
