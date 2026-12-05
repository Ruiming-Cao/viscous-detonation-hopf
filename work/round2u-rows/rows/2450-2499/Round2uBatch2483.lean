import Round2uBatch2483P0
import Round2uBatch2483P1
import Round2uBatch2483P2
import Round2uBatch2483P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2483S0N1536 : Budget r2483Packed 2483 r2483Den 0 1536 96 := @join r2483Packed 2483 r2483Den 0 768 768 48 48 r2483Part0 r2483Part1
private theorem r2483S1536N1172 : Budget r2483Packed 2483 r2483Den 1536 1172 1709 := @join r2483Packed 2483 r2483Den 1536 768 404 48 1661 r2483Part2 r2483Part3
private theorem r2483S0N2708 : Budget r2483Packed 2483 r2483Den 0 2708 1805 := @join r2483Packed 2483 r2483Den 0 1536 1172 96 1709 r2483S0N1536 r2483S1536N1172
theorem r2483 : (∑ j : Row, |coeff 2483 j|) ≤ 8/10^11 :=
  close_row 2483 (p:=r2483Packed) (d:=r2483Den) (b:=1805) r2483Bits r2483Scale (by decide) r2483S0N2708
#print axioms r2483
end HopfSpec.MixedReport.FrozenRows.RowBatch
