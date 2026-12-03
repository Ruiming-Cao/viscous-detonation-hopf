import Round2uBatch0234P0
import Round2uBatch0234P1
import Round2uBatch0234P2
import Round2uBatch0234P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0234S0N1536 : Budget r0234Packed 234 r0234Den 0 1536 3997 := @join r0234Packed 234 r0234Den 0 768 768 1665 2332 r0234Part0 r0234Part1
private theorem r0234S1536N1172 : Budget r0234Packed 234 r0234Den 1536 1172 2253 := @join r0234Packed 234 r0234Den 1536 768 404 2227 26 r0234Part2 r0234Part3
private theorem r0234S0N2708 : Budget r0234Packed 234 r0234Den 0 2708 6250 := @join r0234Packed 234 r0234Den 0 1536 1172 3997 2253 r0234S0N1536 r0234S1536N1172
theorem r0234 : (∑ j : Row, |coeff 234 j|) ≤ 8/10^11 :=
  close_row 234 (p:=r0234Packed) (d:=r0234Den) (b:=6250) r0234Bits r0234Scale (by decide) r0234S0N2708
#print axioms r0234
end HopfSpec.MixedReport.FrozenRows.RowBatch
