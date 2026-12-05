import Round2uBatch2604P0
import Round2uBatch2604P1
import Round2uBatch2604P2
import Round2uBatch2604P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2604S0N1536 : Budget r2604Packed 2604 r2604Den 0 1536 96 := @join r2604Packed 2604 r2604Den 0 768 768 48 48 r2604Part0 r2604Part1
private theorem r2604S1536N1172 : Budget r2604Packed 2604 r2604Den 1536 1172 525 := @join r2604Packed 2604 r2604Den 1536 768 404 48 477 r2604Part2 r2604Part3
private theorem r2604S0N2708 : Budget r2604Packed 2604 r2604Den 0 2708 621 := @join r2604Packed 2604 r2604Den 0 1536 1172 96 525 r2604S0N1536 r2604S1536N1172
theorem r2604 : (∑ j : Row, |coeff 2604 j|) ≤ 8/10^11 :=
  close_row 2604 (p:=r2604Packed) (d:=r2604Den) (b:=621) r2604Bits r2604Scale (by decide) r2604S0N2708
#print axioms r2604
end HopfSpec.MixedReport.FrozenRows.RowBatch
