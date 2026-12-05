import Round2uBatch1689P0
import Round2uBatch1689P1
import Round2uBatch1689P2
import Round2uBatch1689P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1689S0N1536 : Budget r1689Packed 1689 r1689Den 0 1536 96 := @join r1689Packed 1689 r1689Den 0 768 768 48 48 r1689Part0 r1689Part1
private theorem r1689S1536N1172 : Budget r1689Packed 1689 r1689Den 1536 1172 1142 := @join r1689Packed 1689 r1689Den 1536 768 404 1117 25 r1689Part2 r1689Part3
private theorem r1689S0N2708 : Budget r1689Packed 1689 r1689Den 0 2708 1238 := @join r1689Packed 1689 r1689Den 0 1536 1172 96 1142 r1689S0N1536 r1689S1536N1172
theorem r1689 : (∑ j : Row, |coeff 1689 j|) ≤ 8/10^11 :=
  close_row 1689 (p:=r1689Packed) (d:=r1689Den) (b:=1238) r1689Bits r1689Scale (by decide) r1689S0N2708
#print axioms r1689
end HopfSpec.MixedReport.FrozenRows.RowBatch
