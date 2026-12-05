import Round2uBatch1380P0
import Round2uBatch1380P1
import Round2uBatch1380P2
import Round2uBatch1380P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1380S0N1536 : Budget r1380Packed 1380 r1380Den 0 1536 235 := @join r1380Packed 1380 r1380Den 0 768 768 48 187 r1380Part0 r1380Part1
private theorem r1380S1536N1172 : Budget r1380Packed 1380 r1380Den 1536 1172 649 := @join r1380Packed 1380 r1380Den 1536 768 404 624 25 r1380Part2 r1380Part3
private theorem r1380S0N2708 : Budget r1380Packed 1380 r1380Den 0 2708 884 := @join r1380Packed 1380 r1380Den 0 1536 1172 235 649 r1380S0N1536 r1380S1536N1172
theorem r1380 : (∑ j : Row, |coeff 1380 j|) ≤ 8/10^11 :=
  close_row 1380 (p:=r1380Packed) (d:=r1380Den) (b:=884) r1380Bits r1380Scale (by decide) r1380S0N2708
#print axioms r1380
end HopfSpec.MixedReport.FrozenRows.RowBatch
