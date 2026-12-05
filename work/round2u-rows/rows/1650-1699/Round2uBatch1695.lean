import Round2uBatch1695P0
import Round2uBatch1695P1
import Round2uBatch1695P2
import Round2uBatch1695P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1695S0N1536 : Budget r1695Packed 1695 r1695Den 0 1536 96 := @join r1695Packed 1695 r1695Den 0 768 768 48 48 r1695Part0 r1695Part1
private theorem r1695S1536N1172 : Budget r1695Packed 1695 r1695Den 1536 1172 667 := @join r1695Packed 1695 r1695Den 1536 768 404 642 25 r1695Part2 r1695Part3
private theorem r1695S0N2708 : Budget r1695Packed 1695 r1695Den 0 2708 763 := @join r1695Packed 1695 r1695Den 0 1536 1172 96 667 r1695S0N1536 r1695S1536N1172
theorem r1695 : (∑ j : Row, |coeff 1695 j|) ≤ 8/10^11 :=
  close_row 1695 (p:=r1695Packed) (d:=r1695Den) (b:=763) r1695Bits r1695Scale (by decide) r1695S0N2708
#print axioms r1695
end HopfSpec.MixedReport.FrozenRows.RowBatch
