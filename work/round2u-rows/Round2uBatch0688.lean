import Round2uBatch0688P0
import Round2uBatch0688P1
import Round2uBatch0688P2
import Round2uBatch0688P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0688S0N1536 : Budget r0688Packed 688 r0688Den 0 1536 658 := @join r0688Packed 688 r0688Den 0 768 768 103 555 r0688Part0 r0688Part1
private theorem r0688S1536N1172 : Budget r0688Packed 688 r0688Den 1536 1172 615 := @join r0688Packed 688 r0688Den 1536 768 404 590 25 r0688Part2 r0688Part3
private theorem r0688S0N2708 : Budget r0688Packed 688 r0688Den 0 2708 1273 := @join r0688Packed 688 r0688Den 0 1536 1172 658 615 r0688S0N1536 r0688S1536N1172
theorem r0688 : (∑ j : Row, |coeff 688 j|) ≤ 8/10^11 :=
  close_row 688 (p:=r0688Packed) (d:=r0688Den) (b:=1273) r0688Bits r0688Scale (by decide) r0688S0N2708
#print axioms r0688
end HopfSpec.MixedReport.FrozenRows.RowBatch
