import Round2uBatch2013P0
import Round2uBatch2013P1
import Round2uBatch2013P2
import Round2uBatch2013P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2013S0N1536 : Budget r2013Packed 2013 r2013Den 0 1536 96 := @join r2013Packed 2013 r2013Den 0 768 768 48 48 r2013Part0 r2013Part1
private theorem r2013S1536N1172 : Budget r2013Packed 2013 r2013Den 1536 1172 427 := @join r2013Packed 2013 r2013Den 1536 768 404 402 25 r2013Part2 r2013Part3
private theorem r2013S0N2708 : Budget r2013Packed 2013 r2013Den 0 2708 523 := @join r2013Packed 2013 r2013Den 0 1536 1172 96 427 r2013S0N1536 r2013S1536N1172
theorem r2013 : (∑ j : Row, |coeff 2013 j|) ≤ 8/10^11 :=
  close_row 2013 (p:=r2013Packed) (d:=r2013Den) (b:=523) r2013Bits r2013Scale (by decide) r2013S0N2708
#print axioms r2013
end HopfSpec.MixedReport.FrozenRows.RowBatch
