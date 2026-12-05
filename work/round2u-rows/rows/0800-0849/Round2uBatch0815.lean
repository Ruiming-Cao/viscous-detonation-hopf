import Round2uBatch0815P0
import Round2uBatch0815P1
import Round2uBatch0815P2
import Round2uBatch0815P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0815S0N1536 : Budget r0815Packed 815 r0815Den 0 1536 816 := @join r0815Packed 815 r0815Den 0 768 768 48 768 r0815Part0 r0815Part1
private theorem r0815S1536N1172 : Budget r0815Packed 815 r0815Den 1536 1172 842 := @join r0815Packed 815 r0815Den 1536 768 404 817 25 r0815Part2 r0815Part3
private theorem r0815S0N2708 : Budget r0815Packed 815 r0815Den 0 2708 1658 := @join r0815Packed 815 r0815Den 0 1536 1172 816 842 r0815S0N1536 r0815S1536N1172
theorem r0815 : (∑ j : Row, |coeff 815 j|) ≤ 8/10^11 :=
  close_row 815 (p:=r0815Packed) (d:=r0815Den) (b:=1658) r0815Bits r0815Scale (by decide) r0815S0N2708
#print axioms r0815
end HopfSpec.MixedReport.FrozenRows.RowBatch
