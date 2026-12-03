import Round2uBatch0653P0
import Round2uBatch0653P1
import Round2uBatch0653P2
import Round2uBatch0653P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0653S0N1536 : Budget r0653Packed 653 r0653Den 0 1536 1571 := @join r0653Packed 653 r0653Den 0 768 768 251 1320 r0653Part0 r0653Part1
private theorem r0653S1536N1172 : Budget r0653Packed 653 r0653Den 1536 1172 1310 := @join r0653Packed 653 r0653Den 1536 768 404 1285 25 r0653Part2 r0653Part3
private theorem r0653S0N2708 : Budget r0653Packed 653 r0653Den 0 2708 2881 := @join r0653Packed 653 r0653Den 0 1536 1172 1571 1310 r0653S0N1536 r0653S1536N1172
theorem r0653 : (∑ j : Row, |coeff 653 j|) ≤ 8/10^11 :=
  close_row 653 (p:=r0653Packed) (d:=r0653Den) (b:=2881) r0653Bits r0653Scale (by decide) r0653S0N2708
#print axioms r0653
end HopfSpec.MixedReport.FrozenRows.RowBatch
