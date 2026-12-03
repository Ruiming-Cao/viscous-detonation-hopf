import Round2uBatch0171P0
import Round2uBatch0171P1
import Round2uBatch0171P2
import Round2uBatch0171P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0171S0N1536 : Budget r0171Packed 171 r0171Den 0 1536 1357 := @join r0171Packed 171 r0171Den 0 768 768 620 737 r0171Part0 r0171Part1
private theorem r0171S1536N1172 : Budget r0171Packed 171 r0171Den 1536 1172 770 := @join r0171Packed 171 r0171Den 1536 768 404 745 25 r0171Part2 r0171Part3
private theorem r0171S0N2708 : Budget r0171Packed 171 r0171Den 0 2708 2127 := @join r0171Packed 171 r0171Den 0 1536 1172 1357 770 r0171S0N1536 r0171S1536N1172
theorem r0171 : (∑ j : Row, |coeff 171 j|) ≤ 8/10^11 :=
  close_row 171 (p:=r0171Packed) (d:=r0171Den) (b:=2127) r0171Bits r0171Scale (by decide) r0171S0N2708
#print axioms r0171
end HopfSpec.MixedReport.FrozenRows.RowBatch
