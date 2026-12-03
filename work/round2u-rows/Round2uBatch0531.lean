import Round2uBatch0531P0
import Round2uBatch0531P1
import Round2uBatch0531P2
import Round2uBatch0531P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0531S0N1536 : Budget r0531Packed 531 r0531Den 0 1536 1073 := @join r0531Packed 531 r0531Den 0 768 768 302 771 r0531Part0 r0531Part1
private theorem r0531S1536N1172 : Budget r0531Packed 531 r0531Den 1536 1172 777 := @join r0531Packed 531 r0531Den 1536 768 404 752 25 r0531Part2 r0531Part3
private theorem r0531S0N2708 : Budget r0531Packed 531 r0531Den 0 2708 1850 := @join r0531Packed 531 r0531Den 0 1536 1172 1073 777 r0531S0N1536 r0531S1536N1172
theorem r0531 : (∑ j : Row, |coeff 531 j|) ≤ 8/10^11 :=
  close_row 531 (p:=r0531Packed) (d:=r0531Den) (b:=1850) r0531Bits r0531Scale (by decide) r0531S0N2708
#print axioms r0531
end HopfSpec.MixedReport.FrozenRows.RowBatch
