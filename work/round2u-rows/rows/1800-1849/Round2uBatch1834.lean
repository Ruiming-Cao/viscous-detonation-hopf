import Round2uBatch1834P0
import Round2uBatch1834P1
import Round2uBatch1834P2
import Round2uBatch1834P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1834S0N1536 : Budget r1834Packed 1834 r1834Den 0 1536 96 := @join r1834Packed 1834 r1834Den 0 768 768 48 48 r1834Part0 r1834Part1
private theorem r1834S1536N1172 : Budget r1834Packed 1834 r1834Den 1536 1172 1471 := @join r1834Packed 1834 r1834Den 1536 768 404 1446 25 r1834Part2 r1834Part3
private theorem r1834S0N2708 : Budget r1834Packed 1834 r1834Den 0 2708 1567 := @join r1834Packed 1834 r1834Den 0 1536 1172 96 1471 r1834S0N1536 r1834S1536N1172
theorem r1834 : (∑ j : Row, |coeff 1834 j|) ≤ 8/10^11 :=
  close_row 1834 (p:=r1834Packed) (d:=r1834Den) (b:=1567) r1834Bits r1834Scale (by decide) r1834S0N2708
#print axioms r1834
end HopfSpec.MixedReport.FrozenRows.RowBatch
