import Round2uBatch1791P0
import Round2uBatch1791P1
import Round2uBatch1791P2
import Round2uBatch1791P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1791S0N1536 : Budget r1791Packed 1791 r1791Den 0 1536 96 := @join r1791Packed 1791 r1791Den 0 768 768 48 48 r1791Part0 r1791Part1
private theorem r1791S1536N1172 : Budget r1791Packed 1791 r1791Den 1536 1172 571 := @join r1791Packed 1791 r1791Den 1536 768 404 546 25 r1791Part2 r1791Part3
private theorem r1791S0N2708 : Budget r1791Packed 1791 r1791Den 0 2708 667 := @join r1791Packed 1791 r1791Den 0 1536 1172 96 571 r1791S0N1536 r1791S1536N1172
theorem r1791 : (∑ j : Row, |coeff 1791 j|) ≤ 8/10^11 :=
  close_row 1791 (p:=r1791Packed) (d:=r1791Den) (b:=667) r1791Bits r1791Scale (by decide) r1791S0N2708
#print axioms r1791
end HopfSpec.MixedReport.FrozenRows.RowBatch
