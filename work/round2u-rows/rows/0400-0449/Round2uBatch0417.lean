import Round2uBatch0417P0
import Round2uBatch0417P1
import Round2uBatch0417P2
import Round2uBatch0417P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0417S0N1536 : Budget r0417Packed 417 r0417Den 0 1536 2041 := @join r0417Packed 417 r0417Den 0 768 768 631 1410 r0417Part0 r0417Part1
private theorem r0417S1536N1172 : Budget r0417Packed 417 r0417Den 1536 1172 1395 := @join r0417Packed 417 r0417Den 1536 768 404 1370 25 r0417Part2 r0417Part3
private theorem r0417S0N2708 : Budget r0417Packed 417 r0417Den 0 2708 3436 := @join r0417Packed 417 r0417Den 0 1536 1172 2041 1395 r0417S0N1536 r0417S1536N1172
theorem r0417 : (∑ j : Row, |coeff 417 j|) ≤ 8/10^11 :=
  close_row 417 (p:=r0417Packed) (d:=r0417Den) (b:=3436) r0417Bits r0417Scale (by decide) r0417S0N2708
#print axioms r0417
end HopfSpec.MixedReport.FrozenRows.RowBatch
