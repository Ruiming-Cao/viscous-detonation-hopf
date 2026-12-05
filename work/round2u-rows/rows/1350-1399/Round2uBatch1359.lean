import Round2uBatch1359P0
import Round2uBatch1359P1
import Round2uBatch1359P2
import Round2uBatch1359P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1359S0N1536 : Budget r1359Packed 1359 r1359Den 0 1536 296 := @join r1359Packed 1359 r1359Den 0 768 768 48 248 r1359Part0 r1359Part1
private theorem r1359S1536N1172 : Budget r1359Packed 1359 r1359Den 1536 1172 752 := @join r1359Packed 1359 r1359Den 1536 768 404 727 25 r1359Part2 r1359Part3
private theorem r1359S0N2708 : Budget r1359Packed 1359 r1359Den 0 2708 1048 := @join r1359Packed 1359 r1359Den 0 1536 1172 296 752 r1359S0N1536 r1359S1536N1172
theorem r1359 : (∑ j : Row, |coeff 1359 j|) ≤ 8/10^11 :=
  close_row 1359 (p:=r1359Packed) (d:=r1359Den) (b:=1048) r1359Bits r1359Scale (by decide) r1359S0N2708
#print axioms r1359
end HopfSpec.MixedReport.FrozenRows.RowBatch
