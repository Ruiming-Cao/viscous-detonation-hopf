import Round2uBatch2662P0
import Round2uBatch2662P1
import Round2uBatch2662P2
import Round2uBatch2662P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2662S0N1536 : Budget r2662Packed 2662 r2662Den 0 1536 96 := @join r2662Packed 2662 r2662Den 0 768 768 48 48 r2662Part0 r2662Part1
private theorem r2662S1536N1172 : Budget r2662Packed 2662 r2662Den 1536 1172 2608 := @join r2662Packed 2662 r2662Den 1536 768 404 48 2560 r2662Part2 r2662Part3
private theorem r2662S0N2708 : Budget r2662Packed 2662 r2662Den 0 2708 2704 := @join r2662Packed 2662 r2662Den 0 1536 1172 96 2608 r2662S0N1536 r2662S1536N1172
theorem r2662 : (∑ j : Row, |coeff 2662 j|) ≤ 8/10^11 :=
  close_row 2662 (p:=r2662Packed) (d:=r2662Den) (b:=2704) r2662Bits r2662Scale (by decide) r2662S0N2708
#print axioms r2662
end HopfSpec.MixedReport.FrozenRows.RowBatch
