import Round2uBatch0779P0
import Round2uBatch0779P1
import Round2uBatch0779P2
import Round2uBatch0779P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0779S0N1536 : Budget r0779Packed 779 r0779Den 0 1536 867 := @join r0779Packed 779 r0779Den 0 768 768 56 811 r0779Part0 r0779Part1
private theorem r0779S1536N1172 : Budget r0779Packed 779 r0779Den 1536 1172 794 := @join r0779Packed 779 r0779Den 1536 768 404 769 25 r0779Part2 r0779Part3
private theorem r0779S0N2708 : Budget r0779Packed 779 r0779Den 0 2708 1661 := @join r0779Packed 779 r0779Den 0 1536 1172 867 794 r0779S0N1536 r0779S1536N1172
theorem r0779 : (∑ j : Row, |coeff 779 j|) ≤ 8/10^11 :=
  close_row 779 (p:=r0779Packed) (d:=r0779Den) (b:=1661) r0779Bits r0779Scale (by decide) r0779S0N2708
#print axioms r0779
end HopfSpec.MixedReport.FrozenRows.RowBatch
