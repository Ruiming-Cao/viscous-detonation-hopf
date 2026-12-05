import Round2uBatch1364P0
import Round2uBatch1364P1
import Round2uBatch1364P2
import Round2uBatch1364P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1364S0N1536 : Budget r1364Packed 1364 r1364Den 0 1536 226 := @join r1364Packed 1364 r1364Den 0 768 768 48 178 r1364Part0 r1364Part1
private theorem r1364S1536N1172 : Budget r1364Packed 1364 r1364Den 1536 1172 606 := @join r1364Packed 1364 r1364Den 1536 768 404 581 25 r1364Part2 r1364Part3
private theorem r1364S0N2708 : Budget r1364Packed 1364 r1364Den 0 2708 832 := @join r1364Packed 1364 r1364Den 0 1536 1172 226 606 r1364S0N1536 r1364S1536N1172
theorem r1364 : (∑ j : Row, |coeff 1364 j|) ≤ 8/10^11 :=
  close_row 1364 (p:=r1364Packed) (d:=r1364Den) (b:=832) r1364Bits r1364Scale (by decide) r1364S0N2708
#print axioms r1364
end HopfSpec.MixedReport.FrozenRows.RowBatch
