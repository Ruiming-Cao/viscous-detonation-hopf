import Round2uBatch2124P0
import Round2uBatch2124P1
import Round2uBatch2124P2
import Round2uBatch2124P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2124S0N1536 : Budget r2124Packed 2124 r2124Den 0 1536 96 := @join r2124Packed 2124 r2124Den 0 768 768 48 48 r2124Part0 r2124Part1
private theorem r2124S1536N1172 : Budget r2124Packed 2124 r2124Den 1536 1172 131 := @join r2124Packed 2124 r2124Den 1536 768 404 106 25 r2124Part2 r2124Part3
private theorem r2124S0N2708 : Budget r2124Packed 2124 r2124Den 0 2708 227 := @join r2124Packed 2124 r2124Den 0 1536 1172 96 131 r2124S0N1536 r2124S1536N1172
theorem r2124 : (∑ j : Row, |coeff 2124 j|) ≤ 8/10^11 :=
  close_row 2124 (p:=r2124Packed) (d:=r2124Den) (b:=227) r2124Bits r2124Scale (by decide) r2124S0N2708
#print axioms r2124
end HopfSpec.MixedReport.FrozenRows.RowBatch
