import Round2uBatch0847P0
import Round2uBatch0847P1
import Round2uBatch0847P2
import Round2uBatch0847P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0847S0N1536 : Budget r0847Packed 847 r0847Den 0 1536 783 := @join r0847Packed 847 r0847Den 0 768 768 48 735 r0847Part0 r0847Part1
private theorem r0847S1536N1172 : Budget r0847Packed 847 r0847Den 1536 1172 769 := @join r0847Packed 847 r0847Den 1536 768 404 744 25 r0847Part2 r0847Part3
private theorem r0847S0N2708 : Budget r0847Packed 847 r0847Den 0 2708 1552 := @join r0847Packed 847 r0847Den 0 1536 1172 783 769 r0847S0N1536 r0847S1536N1172
theorem r0847 : (∑ j : Row, |coeff 847 j|) ≤ 8/10^11 :=
  close_row 847 (p:=r0847Packed) (d:=r0847Den) (b:=1552) r0847Bits r0847Scale (by decide) r0847S0N2708
#print axioms r0847
end HopfSpec.MixedReport.FrozenRows.RowBatch
