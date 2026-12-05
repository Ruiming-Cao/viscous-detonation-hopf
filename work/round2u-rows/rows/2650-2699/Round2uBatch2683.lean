import Round2uBatch2683P0
import Round2uBatch2683P1
import Round2uBatch2683P2
import Round2uBatch2683P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2683S0N1536 : Budget r2683Packed 2683 r2683Den 0 1536 96 := @join r2683Packed 2683 r2683Den 0 768 768 48 48 r2683Part0 r2683Part1
private theorem r2683S1536N1172 : Budget r2683Packed 2683 r2683Den 1536 1172 1361 := @join r2683Packed 2683 r2683Den 1536 768 404 48 1313 r2683Part2 r2683Part3
private theorem r2683S0N2708 : Budget r2683Packed 2683 r2683Den 0 2708 1457 := @join r2683Packed 2683 r2683Den 0 1536 1172 96 1361 r2683S0N1536 r2683S1536N1172
theorem r2683 : (∑ j : Row, |coeff 2683 j|) ≤ 8/10^11 :=
  close_row 2683 (p:=r2683Packed) (d:=r2683Den) (b:=1457) r2683Bits r2683Scale (by decide) r2683S0N2708
#print axioms r2683
end HopfSpec.MixedReport.FrozenRows.RowBatch
