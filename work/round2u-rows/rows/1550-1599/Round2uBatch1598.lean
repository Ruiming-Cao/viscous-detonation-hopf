import Round2uBatch1598P0
import Round2uBatch1598P1
import Round2uBatch1598P2
import Round2uBatch1598P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1598S0N1536 : Budget r1598Packed 1598 r1598Den 0 1536 96 := @join r1598Packed 1598 r1598Den 0 768 768 48 48 r1598Part0 r1598Part1
private theorem r1598S1536N1172 : Budget r1598Packed 1598 r1598Den 1536 1172 2068 := @join r1598Packed 1598 r1598Den 1536 768 404 2042 26 r1598Part2 r1598Part3
private theorem r1598S0N2708 : Budget r1598Packed 1598 r1598Den 0 2708 2164 := @join r1598Packed 1598 r1598Den 0 1536 1172 96 2068 r1598S0N1536 r1598S1536N1172
theorem r1598 : (∑ j : Row, |coeff 1598 j|) ≤ 8/10^11 :=
  close_row 1598 (p:=r1598Packed) (d:=r1598Den) (b:=2164) r1598Bits r1598Scale (by decide) r1598S0N2708
#print axioms r1598
end HopfSpec.MixedReport.FrozenRows.RowBatch
