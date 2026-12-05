import Round2uBatch1727P0
import Round2uBatch1727P1
import Round2uBatch1727P2
import Round2uBatch1727P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1727S0N1536 : Budget r1727Packed 1727 r1727Den 0 1536 96 := @join r1727Packed 1727 r1727Den 0 768 768 48 48 r1727Part0 r1727Part1
private theorem r1727S1536N1172 : Budget r1727Packed 1727 r1727Den 1536 1172 644 := @join r1727Packed 1727 r1727Den 1536 768 404 619 25 r1727Part2 r1727Part3
private theorem r1727S0N2708 : Budget r1727Packed 1727 r1727Den 0 2708 740 := @join r1727Packed 1727 r1727Den 0 1536 1172 96 644 r1727S0N1536 r1727S1536N1172
theorem r1727 : (∑ j : Row, |coeff 1727 j|) ≤ 8/10^11 :=
  close_row 1727 (p:=r1727Packed) (d:=r1727Den) (b:=740) r1727Bits r1727Scale (by decide) r1727S0N2708
#print axioms r1727
end HopfSpec.MixedReport.FrozenRows.RowBatch
