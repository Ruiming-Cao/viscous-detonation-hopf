import Round2uBatch1027P0
import Round2uBatch1027P1
import Round2uBatch1027P2
import Round2uBatch1027P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1027S0N1536 : Budget r1027Packed 1027 r1027Den 0 1536 640 := @join r1027Packed 1027 r1027Den 0 768 768 48 592 r1027Part0 r1027Part1
private theorem r1027S1536N1172 : Budget r1027Packed 1027 r1027Den 1536 1172 821 := @join r1027Packed 1027 r1027Den 1536 768 404 796 25 r1027Part2 r1027Part3
private theorem r1027S0N2708 : Budget r1027Packed 1027 r1027Den 0 2708 1461 := @join r1027Packed 1027 r1027Den 0 1536 1172 640 821 r1027S0N1536 r1027S1536N1172
theorem r1027 : (∑ j : Row, |coeff 1027 j|) ≤ 8/10^11 :=
  close_row 1027 (p:=r1027Packed) (d:=r1027Den) (b:=1461) r1027Bits r1027Scale (by decide) r1027S0N2708
#print axioms r1027
end HopfSpec.MixedReport.FrozenRows.RowBatch
