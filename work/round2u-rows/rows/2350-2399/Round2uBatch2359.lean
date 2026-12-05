import Round2uBatch2359P0
import Round2uBatch2359P1
import Round2uBatch2359P2
import Round2uBatch2359P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2359S0N1536 : Budget r2359Packed 2359 r2359Den 0 1536 96 := @join r2359Packed 2359 r2359Den 0 768 768 48 48 r2359Part0 r2359Part1
private theorem r2359S1536N1172 : Budget r2359Packed 2359 r2359Den 1536 1172 341 := @join r2359Packed 2359 r2359Den 1536 768 404 48 293 r2359Part2 r2359Part3
private theorem r2359S0N2708 : Budget r2359Packed 2359 r2359Den 0 2708 437 := @join r2359Packed 2359 r2359Den 0 1536 1172 96 341 r2359S0N1536 r2359S1536N1172
theorem r2359 : (∑ j : Row, |coeff 2359 j|) ≤ 8/10^11 :=
  close_row 2359 (p:=r2359Packed) (d:=r2359Den) (b:=437) r2359Bits r2359Scale (by decide) r2359S0N2708
#print axioms r2359
end HopfSpec.MixedReport.FrozenRows.RowBatch
