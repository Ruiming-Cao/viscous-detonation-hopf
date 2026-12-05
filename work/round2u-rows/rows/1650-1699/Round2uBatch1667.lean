import Round2uBatch1667P0
import Round2uBatch1667P1
import Round2uBatch1667P2
import Round2uBatch1667P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1667S0N1536 : Budget r1667Packed 1667 r1667Den 0 1536 96 := @join r1667Packed 1667 r1667Den 0 768 768 48 48 r1667Part0 r1667Part1
private theorem r1667S1536N1172 : Budget r1667Packed 1667 r1667Den 1536 1172 750 := @join r1667Packed 1667 r1667Den 1536 768 404 725 25 r1667Part2 r1667Part3
private theorem r1667S0N2708 : Budget r1667Packed 1667 r1667Den 0 2708 846 := @join r1667Packed 1667 r1667Den 0 1536 1172 96 750 r1667S0N1536 r1667S1536N1172
theorem r1667 : (∑ j : Row, |coeff 1667 j|) ≤ 8/10^11 :=
  close_row 1667 (p:=r1667Packed) (d:=r1667Den) (b:=846) r1667Bits r1667Scale (by decide) r1667S0N2708
#print axioms r1667
end HopfSpec.MixedReport.FrozenRows.RowBatch
