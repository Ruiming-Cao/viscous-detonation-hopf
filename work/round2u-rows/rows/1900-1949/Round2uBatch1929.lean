import Round2uBatch1929P0
import Round2uBatch1929P1
import Round2uBatch1929P2
import Round2uBatch1929P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1929S0N1536 : Budget r1929Packed 1929 r1929Den 0 1536 96 := @join r1929Packed 1929 r1929Den 0 768 768 48 48 r1929Part0 r1929Part1
private theorem r1929S1536N1172 : Budget r1929Packed 1929 r1929Den 1536 1172 615 := @join r1929Packed 1929 r1929Den 1536 768 404 590 25 r1929Part2 r1929Part3
private theorem r1929S0N2708 : Budget r1929Packed 1929 r1929Den 0 2708 711 := @join r1929Packed 1929 r1929Den 0 1536 1172 96 615 r1929S0N1536 r1929S1536N1172
theorem r1929 : (∑ j : Row, |coeff 1929 j|) ≤ 8/10^11 :=
  close_row 1929 (p:=r1929Packed) (d:=r1929Den) (b:=711) r1929Bits r1929Scale (by decide) r1929S0N2708
#print axioms r1929
end HopfSpec.MixedReport.FrozenRows.RowBatch
