import Round2uBatch1909P0
import Round2uBatch1909P1
import Round2uBatch1909P2
import Round2uBatch1909P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1909S0N1536 : Budget r1909Packed 1909 r1909Den 0 1536 96 := @join r1909Packed 1909 r1909Den 0 768 768 48 48 r1909Part0 r1909Part1
private theorem r1909S1536N1172 : Budget r1909Packed 1909 r1909Den 1536 1172 648 := @join r1909Packed 1909 r1909Den 1536 768 404 623 25 r1909Part2 r1909Part3
private theorem r1909S0N2708 : Budget r1909Packed 1909 r1909Den 0 2708 744 := @join r1909Packed 1909 r1909Den 0 1536 1172 96 648 r1909S0N1536 r1909S1536N1172
theorem r1909 : (∑ j : Row, |coeff 1909 j|) ≤ 8/10^11 :=
  close_row 1909 (p:=r1909Packed) (d:=r1909Den) (b:=744) r1909Bits r1909Scale (by decide) r1909S0N2708
#print axioms r1909
end HopfSpec.MixedReport.FrozenRows.RowBatch
