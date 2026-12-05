import Round2uBatch2600P0
import Round2uBatch2600P1
import Round2uBatch2600P2
import Round2uBatch2600P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2600S0N1536 : Budget r2600Packed 2600 r2600Den 0 1536 96 := @join r2600Packed 2600 r2600Den 0 768 768 48 48 r2600Part0 r2600Part1
private theorem r2600S1536N1172 : Budget r2600Packed 2600 r2600Den 1536 1172 519 := @join r2600Packed 2600 r2600Den 1536 768 404 48 471 r2600Part2 r2600Part3
private theorem r2600S0N2708 : Budget r2600Packed 2600 r2600Den 0 2708 615 := @join r2600Packed 2600 r2600Den 0 1536 1172 96 519 r2600S0N1536 r2600S1536N1172
theorem r2600 : (∑ j : Row, |coeff 2600 j|) ≤ 8/10^11 :=
  close_row 2600 (p:=r2600Packed) (d:=r2600Den) (b:=615) r2600Bits r2600Scale (by decide) r2600S0N2708
#print axioms r2600
end HopfSpec.MixedReport.FrozenRows.RowBatch
