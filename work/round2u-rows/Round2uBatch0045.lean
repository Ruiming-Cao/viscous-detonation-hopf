import Round2uBatch0045P0
import Round2uBatch0045P1
import Round2uBatch0045P2
import Round2uBatch0045P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0045S0N1536 : Budget r0045Packed 45 r0045Den 0 1536 2554 := @join r0045Packed 45 r0045Den 0 768 768 1198 1356 r0045Part0 r0045Part1
private theorem r0045S1536N1172 : Budget r0045Packed 45 r0045Den 1536 1172 1431 := @join r0045Packed 45 r0045Den 1536 768 404 1406 25 r0045Part2 r0045Part3
private theorem r0045S0N2708 : Budget r0045Packed 45 r0045Den 0 2708 3985 := @join r0045Packed 45 r0045Den 0 1536 1172 2554 1431 r0045S0N1536 r0045S1536N1172
theorem r0045 : (∑ j : Row, |coeff 45 j|) ≤ 8/10^11 :=
  close_row 45 (p:=r0045Packed) (d:=r0045Den) (b:=3985) r0045Bits r0045Scale (by decide) r0045S0N2708
#print axioms r0045
end HopfSpec.MixedReport.FrozenRows.RowBatch
