import Round2uBatch0646P0
import Round2uBatch0646P1
import Round2uBatch0646P2
import Round2uBatch0646P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0646S0N1536 : Budget r0646Packed 646 r0646Den 0 1536 2849 := @join r0646Packed 646 r0646Den 0 768 768 432 2417 r0646Part0 r0646Part1
private theorem r0646S1536N1172 : Budget r0646Packed 646 r0646Den 1536 1172 2363 := @join r0646Packed 646 r0646Den 1536 768 404 2338 25 r0646Part2 r0646Part3
private theorem r0646S0N2708 : Budget r0646Packed 646 r0646Den 0 2708 5212 := @join r0646Packed 646 r0646Den 0 1536 1172 2849 2363 r0646S0N1536 r0646S1536N1172
theorem r0646 : (∑ j : Row, |coeff 646 j|) ≤ 8/10^11 :=
  close_row 646 (p:=r0646Packed) (d:=r0646Den) (b:=5212) r0646Bits r0646Scale (by decide) r0646S0N2708
#print axioms r0646
end HopfSpec.MixedReport.FrozenRows.RowBatch
