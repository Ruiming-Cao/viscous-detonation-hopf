import Round2uBatch0269P0
import Round2uBatch0269P1
import Round2uBatch0269P2
import Round2uBatch0269P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0269S0N1536 : Budget r0269Packed 269 r0269Den 0 1536 2144 := @join r0269Packed 269 r0269Den 0 768 768 853 1291 r0269Part0 r0269Part1
private theorem r0269S1536N1172 : Budget r0269Packed 269 r0269Den 1536 1172 1386 := @join r0269Packed 269 r0269Den 1536 768 404 1361 25 r0269Part2 r0269Part3
private theorem r0269S0N2708 : Budget r0269Packed 269 r0269Den 0 2708 3530 := @join r0269Packed 269 r0269Den 0 1536 1172 2144 1386 r0269S0N1536 r0269S1536N1172
theorem r0269 : (∑ j : Row, |coeff 269 j|) ≤ 8/10^11 :=
  close_row 269 (p:=r0269Packed) (d:=r0269Den) (b:=3530) r0269Bits r0269Scale (by decide) r0269S0N2708
#print axioms r0269
end HopfSpec.MixedReport.FrozenRows.RowBatch
