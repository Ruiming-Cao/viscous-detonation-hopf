import Round2uBatch2602P0
import Round2uBatch2602P1
import Round2uBatch2602P2
import Round2uBatch2602P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2602S0N1536 : Budget r2602Packed 2602 r2602Den 0 1536 96 := @join r2602Packed 2602 r2602Den 0 768 768 48 48 r2602Part0 r2602Part1
private theorem r2602S1536N1172 : Budget r2602Packed 2602 r2602Den 1536 1172 3833 := @join r2602Packed 2602 r2602Den 1536 768 404 48 3785 r2602Part2 r2602Part3
private theorem r2602S0N2708 : Budget r2602Packed 2602 r2602Den 0 2708 3929 := @join r2602Packed 2602 r2602Den 0 1536 1172 96 3833 r2602S0N1536 r2602S1536N1172
theorem r2602 : (∑ j : Row, |coeff 2602 j|) ≤ 8/10^11 :=
  close_row 2602 (p:=r2602Packed) (d:=r2602Den) (b:=3929) r2602Bits r2602Scale (by decide) r2602S0N2708
#print axioms r2602
end HopfSpec.MixedReport.FrozenRows.RowBatch
