import Round2uBatch1602P0
import Round2uBatch1602P1
import Round2uBatch1602P2
import Round2uBatch1602P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1602S0N1536 : Budget r1602Packed 1602 r1602Den 0 1536 96 := @join r1602Packed 1602 r1602Den 0 768 768 48 48 r1602Part0 r1602Part1
private theorem r1602S1536N1172 : Budget r1602Packed 1602 r1602Den 1536 1172 2189 := @join r1602Packed 1602 r1602Den 1536 768 404 2163 26 r1602Part2 r1602Part3
private theorem r1602S0N2708 : Budget r1602Packed 1602 r1602Den 0 2708 2285 := @join r1602Packed 1602 r1602Den 0 1536 1172 96 2189 r1602S0N1536 r1602S1536N1172
theorem r1602 : (∑ j : Row, |coeff 1602 j|) ≤ 8/10^11 :=
  close_row 1602 (p:=r1602Packed) (d:=r1602Den) (b:=2285) r1602Bits r1602Scale (by decide) r1602S0N2708
#print axioms r1602
end HopfSpec.MixedReport.FrozenRows.RowBatch
