import Round2uBatch0510P0
import Round2uBatch0510P1
import Round2uBatch0510P2
import Round2uBatch0510P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0510S0N1536 : Budget r0510Packed 510 r0510Den 0 1536 3140 := @join r0510Packed 510 r0510Den 0 768 768 823 2317 r0510Part0 r0510Part1
private theorem r0510S1536N1172 : Budget r0510Packed 510 r0510Den 1536 1172 2352 := @join r0510Packed 510 r0510Den 1536 768 404 2327 25 r0510Part2 r0510Part3
private theorem r0510S0N2708 : Budget r0510Packed 510 r0510Den 0 2708 5492 := @join r0510Packed 510 r0510Den 0 1536 1172 3140 2352 r0510S0N1536 r0510S1536N1172
theorem r0510 : (∑ j : Row, |coeff 510 j|) ≤ 8/10^11 :=
  close_row 510 (p:=r0510Packed) (d:=r0510Den) (b:=5492) r0510Bits r0510Scale (by decide) r0510S0N2708
#print axioms r0510
end HopfSpec.MixedReport.FrozenRows.RowBatch
