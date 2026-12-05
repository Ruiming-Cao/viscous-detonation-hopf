import Round2uBatch0786P0
import Round2uBatch0786P1
import Round2uBatch0786P2
import Round2uBatch0786P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0786S0N1536 : Budget r0786Packed 786 r0786Den 0 1536 2389 := @join r0786Packed 786 r0786Den 0 768 768 50 2339 r0786Part0 r0786Part1
private theorem r0786S1536N1172 : Budget r0786Packed 786 r0786Den 1536 1172 2430 := @join r0786Packed 786 r0786Den 1536 768 404 2405 25 r0786Part2 r0786Part3
private theorem r0786S0N2708 : Budget r0786Packed 786 r0786Den 0 2708 4819 := @join r0786Packed 786 r0786Den 0 1536 1172 2389 2430 r0786S0N1536 r0786S1536N1172
theorem r0786 : (∑ j : Row, |coeff 786 j|) ≤ 8/10^11 :=
  close_row 786 (p:=r0786Packed) (d:=r0786Den) (b:=4819) r0786Bits r0786Scale (by decide) r0786S0N2708
#print axioms r0786
end HopfSpec.MixedReport.FrozenRows.RowBatch
