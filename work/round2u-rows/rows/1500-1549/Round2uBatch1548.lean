import Round2uBatch1548P0
import Round2uBatch1548P1
import Round2uBatch1548P2
import Round2uBatch1548P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1548S0N1536 : Budget r1548Packed 1548 r1548Den 0 1536 96 := @join r1548Packed 1548 r1548Den 0 768 768 48 48 r1548Part0 r1548Part1
private theorem r1548S1536N1172 : Budget r1548Packed 1548 r1548Den 1536 1172 600 := @join r1548Packed 1548 r1548Den 1536 768 404 575 25 r1548Part2 r1548Part3
private theorem r1548S0N2708 : Budget r1548Packed 1548 r1548Den 0 2708 696 := @join r1548Packed 1548 r1548Den 0 1536 1172 96 600 r1548S0N1536 r1548S1536N1172
theorem r1548 : (∑ j : Row, |coeff 1548 j|) ≤ 8/10^11 :=
  close_row 1548 (p:=r1548Packed) (d:=r1548Den) (b:=696) r1548Bits r1548Scale (by decide) r1548S0N2708
#print axioms r1548
end HopfSpec.MixedReport.FrozenRows.RowBatch
