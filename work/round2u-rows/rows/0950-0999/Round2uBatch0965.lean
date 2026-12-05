import Round2uBatch0965P0
import Round2uBatch0965P1
import Round2uBatch0965P2
import Round2uBatch0965P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0965S0N1536 : Budget r0965Packed 965 r0965Den 0 1536 1072 := @join r0965Packed 965 r0965Den 0 768 768 48 1024 r0965Part0 r0965Part1
private theorem r0965S1536N1172 : Budget r0965Packed 965 r0965Den 1536 1172 1369 := @join r0965Packed 965 r0965Den 1536 768 404 1344 25 r0965Part2 r0965Part3
private theorem r0965S0N2708 : Budget r0965Packed 965 r0965Den 0 2708 2441 := @join r0965Packed 965 r0965Den 0 1536 1172 1072 1369 r0965S0N1536 r0965S1536N1172
theorem r0965 : (∑ j : Row, |coeff 965 j|) ≤ 8/10^11 :=
  close_row 965 (p:=r0965Packed) (d:=r0965Den) (b:=2441) r0965Bits r0965Scale (by decide) r0965S0N2708
#print axioms r0965
end HopfSpec.MixedReport.FrozenRows.RowBatch
