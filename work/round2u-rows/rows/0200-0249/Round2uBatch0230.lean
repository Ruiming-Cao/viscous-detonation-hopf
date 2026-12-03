import Round2uBatch0230P0
import Round2uBatch0230P1
import Round2uBatch0230P2
import Round2uBatch0230P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0230S0N1536 : Budget r0230Packed 230 r0230Den 0 1536 3935 := @join r0230Packed 230 r0230Den 0 768 768 1672 2263 r0230Part0 r0230Part1
private theorem r0230S1536N1172 : Budget r0230Packed 230 r0230Den 1536 1172 2325 := @join r0230Packed 230 r0230Den 1536 768 404 2299 26 r0230Part2 r0230Part3
private theorem r0230S0N2708 : Budget r0230Packed 230 r0230Den 0 2708 6260 := @join r0230Packed 230 r0230Den 0 1536 1172 3935 2325 r0230S0N1536 r0230S1536N1172
theorem r0230 : (∑ j : Row, |coeff 230 j|) ≤ 8/10^11 :=
  close_row 230 (p:=r0230Packed) (d:=r0230Den) (b:=6260) r0230Bits r0230Scale (by decide) r0230S0N2708
#print axioms r0230
end HopfSpec.MixedReport.FrozenRows.RowBatch
