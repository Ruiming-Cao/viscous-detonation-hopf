import Round2uBatch1680P0
import Round2uBatch1680P1
import Round2uBatch1680P2
import Round2uBatch1680P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1680S0N1536 : Budget r1680Packed 1680 r1680Den 0 1536 96 := @join r1680Packed 1680 r1680Den 0 768 768 48 48 r1680Part0 r1680Part1
private theorem r1680S1536N1172 : Budget r1680Packed 1680 r1680Den 1536 1172 454 := @join r1680Packed 1680 r1680Den 1536 768 404 429 25 r1680Part2 r1680Part3
private theorem r1680S0N2708 : Budget r1680Packed 1680 r1680Den 0 2708 550 := @join r1680Packed 1680 r1680Den 0 1536 1172 96 454 r1680S0N1536 r1680S1536N1172
theorem r1680 : (∑ j : Row, |coeff 1680 j|) ≤ 8/10^11 :=
  close_row 1680 (p:=r1680Packed) (d:=r1680Den) (b:=550) r1680Bits r1680Scale (by decide) r1680S0N2708
#print axioms r1680
end HopfSpec.MixedReport.FrozenRows.RowBatch
