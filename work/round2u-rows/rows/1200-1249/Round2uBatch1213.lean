import Round2uBatch1213P0
import Round2uBatch1213P1
import Round2uBatch1213P2
import Round2uBatch1213P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1213S0N1536 : Budget r1213Packed 1213 r1213Den 0 1536 710 := @join r1213Packed 1213 r1213Den 0 768 768 48 662 r1213Part0 r1213Part1
private theorem r1213S1536N1172 : Budget r1213Packed 1213 r1213Den 1536 1172 1405 := @join r1213Packed 1213 r1213Den 1536 768 404 1380 25 r1213Part2 r1213Part3
private theorem r1213S0N2708 : Budget r1213Packed 1213 r1213Den 0 2708 2115 := @join r1213Packed 1213 r1213Den 0 1536 1172 710 1405 r1213S0N1536 r1213S1536N1172
theorem r1213 : (∑ j : Row, |coeff 1213 j|) ≤ 8/10^11 :=
  close_row 1213 (p:=r1213Packed) (d:=r1213Den) (b:=2115) r1213Bits r1213Scale (by decide) r1213S0N2708
#print axioms r1213
end HopfSpec.MixedReport.FrozenRows.RowBatch
