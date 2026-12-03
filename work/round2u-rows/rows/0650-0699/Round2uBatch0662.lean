import Round2uBatch0662P0
import Round2uBatch0662P1
import Round2uBatch0662P2
import Round2uBatch0662P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0662S0N1536 : Budget r0662Packed 662 r0662Den 0 1536 2769 := @join r0662Packed 662 r0662Den 0 768 768 368 2401 r0662Part0 r0662Part1
private theorem r0662S1536N1172 : Budget r0662Packed 662 r0662Den 1536 1172 2296 := @join r0662Packed 662 r0662Den 1536 768 404 2271 25 r0662Part2 r0662Part3
private theorem r0662S0N2708 : Budget r0662Packed 662 r0662Den 0 2708 5065 := @join r0662Packed 662 r0662Den 0 1536 1172 2769 2296 r0662S0N1536 r0662S1536N1172
theorem r0662 : (∑ j : Row, |coeff 662 j|) ≤ 8/10^11 :=
  close_row 662 (p:=r0662Packed) (d:=r0662Den) (b:=5065) r0662Bits r0662Scale (by decide) r0662S0N2708
#print axioms r0662
end HopfSpec.MixedReport.FrozenRows.RowBatch
