import Round2uBatch0926P0
import Round2uBatch0926P1
import Round2uBatch0926P2
import Round2uBatch0926P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0926S0N1536 : Budget r0926Packed 926 r0926Den 0 1536 2013 := @join r0926Packed 926 r0926Den 0 768 768 48 1965 r0926Part0 r0926Part1
private theorem r0926S1536N1172 : Budget r0926Packed 926 r0926Den 1536 1172 2389 := @join r0926Packed 926 r0926Den 1536 768 404 2364 25 r0926Part2 r0926Part3
private theorem r0926S0N2708 : Budget r0926Packed 926 r0926Den 0 2708 4402 := @join r0926Packed 926 r0926Den 0 1536 1172 2013 2389 r0926S0N1536 r0926S1536N1172
theorem r0926 : (∑ j : Row, |coeff 926 j|) ≤ 8/10^11 :=
  close_row 926 (p:=r0926Packed) (d:=r0926Den) (b:=4402) r0926Bits r0926Scale (by decide) r0926S0N2708
#print axioms r0926
end HopfSpec.MixedReport.FrozenRows.RowBatch
