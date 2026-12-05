import Round2uBatch1817P0
import Round2uBatch1817P1
import Round2uBatch1817P2
import Round2uBatch1817P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1817S0N1536 : Budget r1817Packed 1817 r1817Den 0 1536 96 := @join r1817Packed 1817 r1817Den 0 768 768 48 48 r1817Part0 r1817Part1
private theorem r1817S1536N1172 : Budget r1817Packed 1817 r1817Den 1536 1172 824 := @join r1817Packed 1817 r1817Den 1536 768 404 799 25 r1817Part2 r1817Part3
private theorem r1817S0N2708 : Budget r1817Packed 1817 r1817Den 0 2708 920 := @join r1817Packed 1817 r1817Den 0 1536 1172 96 824 r1817S0N1536 r1817S1536N1172
theorem r1817 : (∑ j : Row, |coeff 1817 j|) ≤ 8/10^11 :=
  close_row 1817 (p:=r1817Packed) (d:=r1817Den) (b:=920) r1817Bits r1817Scale (by decide) r1817S0N2708
#print axioms r1817
end HopfSpec.MixedReport.FrozenRows.RowBatch
