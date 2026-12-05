import Round2uBatch2511P0
import Round2uBatch2511P1
import Round2uBatch2511P2
import Round2uBatch2511P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2511S0N1536 : Budget r2511Packed 2511 r2511Den 0 1536 96 := @join r2511Packed 2511 r2511Den 0 768 768 48 48 r2511Part0 r2511Part1
private theorem r2511S1536N1172 : Budget r2511Packed 2511 r2511Den 1536 1172 1519 := @join r2511Packed 2511 r2511Den 1536 768 404 48 1471 r2511Part2 r2511Part3
private theorem r2511S0N2708 : Budget r2511Packed 2511 r2511Den 0 2708 1615 := @join r2511Packed 2511 r2511Den 0 1536 1172 96 1519 r2511S0N1536 r2511S1536N1172
theorem r2511 : (∑ j : Row, |coeff 2511 j|) ≤ 8/10^11 :=
  close_row 2511 (p:=r2511Packed) (d:=r2511Den) (b:=1615) r2511Bits r2511Scale (by decide) r2511S0N2708
#print axioms r2511
end HopfSpec.MixedReport.FrozenRows.RowBatch
