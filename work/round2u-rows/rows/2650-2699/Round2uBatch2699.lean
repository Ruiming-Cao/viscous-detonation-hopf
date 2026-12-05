import Round2uBatch2699P0
import Round2uBatch2699P1
import Round2uBatch2699P2
import Round2uBatch2699P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2699S0N1536 : Budget r2699Packed 2699 r2699Den 0 1536 96 := @join r2699Packed 2699 r2699Den 0 768 768 48 48 r2699Part0 r2699Part1
private theorem r2699S1536N1172 : Budget r2699Packed 2699 r2699Den 1536 1172 79 := @join r2699Packed 2699 r2699Den 1536 768 404 48 31 r2699Part2 r2699Part3
private theorem r2699S0N2708 : Budget r2699Packed 2699 r2699Den 0 2708 175 := @join r2699Packed 2699 r2699Den 0 1536 1172 96 79 r2699S0N1536 r2699S1536N1172
theorem r2699 : (∑ j : Row, |coeff 2699 j|) ≤ 8/10^11 :=
  close_row 2699 (p:=r2699Packed) (d:=r2699Den) (b:=175) r2699Bits r2699Scale (by decide) r2699S0N2708
#print axioms r2699
end HopfSpec.MixedReport.FrozenRows.RowBatch
