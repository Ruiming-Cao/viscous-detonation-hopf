import Round2uBatch1417P0
import Round2uBatch1417P1
import Round2uBatch1417P2
import Round2uBatch1417P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1417S0N1536 : Budget r1417Packed 1417 r1417Den 0 1536 333 := @join r1417Packed 1417 r1417Den 0 768 768 48 285 r1417Part0 r1417Part1
private theorem r1417S1536N1172 : Budget r1417Packed 1417 r1417Den 1536 1172 1429 := @join r1417Packed 1417 r1417Den 1536 768 404 1403 26 r1417Part2 r1417Part3
private theorem r1417S0N2708 : Budget r1417Packed 1417 r1417Den 0 2708 1762 := @join r1417Packed 1417 r1417Den 0 1536 1172 333 1429 r1417S0N1536 r1417S1536N1172
theorem r1417 : (∑ j : Row, |coeff 1417 j|) ≤ 8/10^11 :=
  close_row 1417 (p:=r1417Packed) (d:=r1417Den) (b:=1762) r1417Bits r1417Scale (by decide) r1417S0N2708
#print axioms r1417
end HopfSpec.MixedReport.FrozenRows.RowBatch
