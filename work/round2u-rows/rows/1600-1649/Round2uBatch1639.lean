import Round2uBatch1639P0
import Round2uBatch1639P1
import Round2uBatch1639P2
import Round2uBatch1639P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1639S0N1536 : Budget r1639Packed 1639 r1639Den 0 1536 96 := @join r1639Packed 1639 r1639Den 0 768 768 48 48 r1639Part0 r1639Part1
private theorem r1639S1536N1172 : Budget r1639Packed 1639 r1639Den 1536 1172 705 := @join r1639Packed 1639 r1639Den 1536 768 404 680 25 r1639Part2 r1639Part3
private theorem r1639S0N2708 : Budget r1639Packed 1639 r1639Den 0 2708 801 := @join r1639Packed 1639 r1639Den 0 1536 1172 96 705 r1639S0N1536 r1639S1536N1172
theorem r1639 : (∑ j : Row, |coeff 1639 j|) ≤ 8/10^11 :=
  close_row 1639 (p:=r1639Packed) (d:=r1639Den) (b:=801) r1639Bits r1639Scale (by decide) r1639S0N2708
#print axioms r1639
end HopfSpec.MixedReport.FrozenRows.RowBatch
