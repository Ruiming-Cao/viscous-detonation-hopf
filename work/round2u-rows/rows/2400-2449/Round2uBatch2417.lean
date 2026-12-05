import Round2uBatch2417P0
import Round2uBatch2417P1
import Round2uBatch2417P2
import Round2uBatch2417P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2417S0N1536 : Budget r2417Packed 2417 r2417Den 0 1536 96 := @join r2417Packed 2417 r2417Den 0 768 768 48 48 r2417Part0 r2417Part1
private theorem r2417S1536N1172 : Budget r2417Packed 2417 r2417Den 1536 1172 1717 := @join r2417Packed 2417 r2417Den 1536 768 404 48 1669 r2417Part2 r2417Part3
private theorem r2417S0N2708 : Budget r2417Packed 2417 r2417Den 0 2708 1813 := @join r2417Packed 2417 r2417Den 0 1536 1172 96 1717 r2417S0N1536 r2417S1536N1172
theorem r2417 : (∑ j : Row, |coeff 2417 j|) ≤ 8/10^11 :=
  close_row 2417 (p:=r2417Packed) (d:=r2417Den) (b:=1813) r2417Bits r2417Scale (by decide) r2417S0N2708
#print axioms r2417
end HopfSpec.MixedReport.FrozenRows.RowBatch
