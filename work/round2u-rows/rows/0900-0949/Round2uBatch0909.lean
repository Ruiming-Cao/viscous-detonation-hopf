import Round2uBatch0909P0
import Round2uBatch0909P1
import Round2uBatch0909P2
import Round2uBatch0909P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0909S0N1536 : Budget r0909Packed 909 r0909Den 0 1536 1265 := @join r0909Packed 909 r0909Den 0 768 768 48 1217 r0909Part0 r0909Part1
private theorem r0909S1536N1172 : Budget r0909Packed 909 r0909Den 1536 1172 1345 := @join r0909Packed 909 r0909Den 1536 768 404 1320 25 r0909Part2 r0909Part3
private theorem r0909S0N2708 : Budget r0909Packed 909 r0909Den 0 2708 2610 := @join r0909Packed 909 r0909Den 0 1536 1172 1265 1345 r0909S0N1536 r0909S1536N1172
theorem r0909 : (∑ j : Row, |coeff 909 j|) ≤ 8/10^11 :=
  close_row 909 (p:=r0909Packed) (d:=r0909Den) (b:=2610) r0909Bits r0909Scale (by decide) r0909S0N2708
#print axioms r0909
end HopfSpec.MixedReport.FrozenRows.RowBatch
