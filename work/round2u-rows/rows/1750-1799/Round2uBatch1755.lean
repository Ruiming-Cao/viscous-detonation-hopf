import Round2uBatch1755P0
import Round2uBatch1755P1
import Round2uBatch1755P2
import Round2uBatch1755P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1755S0N1536 : Budget r1755Packed 1755 r1755Den 0 1536 96 := @join r1755Packed 1755 r1755Den 0 768 768 48 48 r1755Part0 r1755Part1
private theorem r1755S1536N1172 : Budget r1755Packed 1755 r1755Den 1536 1172 548 := @join r1755Packed 1755 r1755Den 1536 768 404 523 25 r1755Part2 r1755Part3
private theorem r1755S0N2708 : Budget r1755Packed 1755 r1755Den 0 2708 644 := @join r1755Packed 1755 r1755Den 0 1536 1172 96 548 r1755S0N1536 r1755S1536N1172
theorem r1755 : (∑ j : Row, |coeff 1755 j|) ≤ 8/10^11 :=
  close_row 1755 (p:=r1755Packed) (d:=r1755Den) (b:=644) r1755Bits r1755Scale (by decide) r1755S0N2708
#print axioms r1755
end HopfSpec.MixedReport.FrozenRows.RowBatch
