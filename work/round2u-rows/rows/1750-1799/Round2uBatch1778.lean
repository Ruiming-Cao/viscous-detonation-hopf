import Round2uBatch1778P0
import Round2uBatch1778P1
import Round2uBatch1778P2
import Round2uBatch1778P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1778S0N1536 : Budget r1778Packed 1778 r1778Den 0 1536 96 := @join r1778Packed 1778 r1778Den 0 768 768 48 48 r1778Part0 r1778Part1
private theorem r1778S1536N1172 : Budget r1778Packed 1778 r1778Den 1536 1172 1529 := @join r1778Packed 1778 r1778Den 1536 768 404 1504 25 r1778Part2 r1778Part3
private theorem r1778S0N2708 : Budget r1778Packed 1778 r1778Den 0 2708 1625 := @join r1778Packed 1778 r1778Den 0 1536 1172 96 1529 r1778S0N1536 r1778S1536N1172
theorem r1778 : (∑ j : Row, |coeff 1778 j|) ≤ 8/10^11 :=
  close_row 1778 (p:=r1778Packed) (d:=r1778Den) (b:=1625) r1778Bits r1778Scale (by decide) r1778S0N2708
#print axioms r1778
end HopfSpec.MixedReport.FrozenRows.RowBatch
