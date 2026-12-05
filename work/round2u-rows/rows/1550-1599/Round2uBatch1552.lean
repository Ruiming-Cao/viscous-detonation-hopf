import Round2uBatch1552P0
import Round2uBatch1552P1
import Round2uBatch1552P2
import Round2uBatch1552P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1552S0N1536 : Budget r1552Packed 1552 r1552Den 0 1536 96 := @join r1552Packed 1552 r1552Den 0 768 768 48 48 r1552Part0 r1552Part1
private theorem r1552S1536N1172 : Budget r1552Packed 1552 r1552Den 1536 1172 609 := @join r1552Packed 1552 r1552Den 1536 768 404 584 25 r1552Part2 r1552Part3
private theorem r1552S0N2708 : Budget r1552Packed 1552 r1552Den 0 2708 705 := @join r1552Packed 1552 r1552Den 0 1536 1172 96 609 r1552S0N1536 r1552S1536N1172
theorem r1552 : (∑ j : Row, |coeff 1552 j|) ≤ 8/10^11 :=
  close_row 1552 (p:=r1552Packed) (d:=r1552Den) (b:=705) r1552Bits r1552Scale (by decide) r1552S0N2708
#print axioms r1552
end HopfSpec.MixedReport.FrozenRows.RowBatch
