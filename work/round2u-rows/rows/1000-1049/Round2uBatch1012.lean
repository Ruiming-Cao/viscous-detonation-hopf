import Round2uBatch1012P0
import Round2uBatch1012P1
import Round2uBatch1012P2
import Round2uBatch1012P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1012S0N1536 : Budget r1012Packed 1012 r1012Den 0 1536 481 := @join r1012Packed 1012 r1012Den 0 768 768 48 433 r1012Part0 r1012Part1
private theorem r1012S1536N1172 : Budget r1012Packed 1012 r1012Den 1536 1172 604 := @join r1012Packed 1012 r1012Den 1536 768 404 579 25 r1012Part2 r1012Part3
private theorem r1012S0N2708 : Budget r1012Packed 1012 r1012Den 0 2708 1085 := @join r1012Packed 1012 r1012Den 0 1536 1172 481 604 r1012S0N1536 r1012S1536N1172
theorem r1012 : (∑ j : Row, |coeff 1012 j|) ≤ 8/10^11 :=
  close_row 1012 (p:=r1012Packed) (d:=r1012Den) (b:=1085) r1012Bits r1012Scale (by decide) r1012S0N2708
#print axioms r1012
end HopfSpec.MixedReport.FrozenRows.RowBatch
