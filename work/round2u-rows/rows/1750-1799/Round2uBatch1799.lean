import Round2uBatch1799P0
import Round2uBatch1799P1
import Round2uBatch1799P2
import Round2uBatch1799P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1799S0N1536 : Budget r1799Packed 1799 r1799Den 0 1536 96 := @join r1799Packed 1799 r1799Den 0 768 768 48 48 r1799Part0 r1799Part1
private theorem r1799S1536N1172 : Budget r1799Packed 1799 r1799Den 1536 1172 553 := @join r1799Packed 1799 r1799Den 1536 768 404 528 25 r1799Part2 r1799Part3
private theorem r1799S0N2708 : Budget r1799Packed 1799 r1799Den 0 2708 649 := @join r1799Packed 1799 r1799Den 0 1536 1172 96 553 r1799S0N1536 r1799S1536N1172
theorem r1799 : (∑ j : Row, |coeff 1799 j|) ≤ 8/10^11 :=
  close_row 1799 (p:=r1799Packed) (d:=r1799Den) (b:=649) r1799Bits r1799Scale (by decide) r1799S0N2708
#print axioms r1799
end HopfSpec.MixedReport.FrozenRows.RowBatch
