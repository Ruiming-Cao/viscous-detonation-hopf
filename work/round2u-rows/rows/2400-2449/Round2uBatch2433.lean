import Round2uBatch2433P0
import Round2uBatch2433P1
import Round2uBatch2433P2
import Round2uBatch2433P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2433S0N1536 : Budget r2433Packed 2433 r2433Den 0 1536 96 := @join r2433Packed 2433 r2433Den 0 768 768 48 48 r2433Part0 r2433Part1
private theorem r2433S1536N1172 : Budget r2433Packed 2433 r2433Den 1536 1172 1935 := @join r2433Packed 2433 r2433Den 1536 768 404 48 1887 r2433Part2 r2433Part3
private theorem r2433S0N2708 : Budget r2433Packed 2433 r2433Den 0 2708 2031 := @join r2433Packed 2433 r2433Den 0 1536 1172 96 1935 r2433S0N1536 r2433S1536N1172
theorem r2433 : (∑ j : Row, |coeff 2433 j|) ≤ 8/10^11 :=
  close_row 2433 (p:=r2433Packed) (d:=r2433Den) (b:=2031) r2433Bits r2433Scale (by decide) r2433S0N2708
#print axioms r2433
end HopfSpec.MixedReport.FrozenRows.RowBatch
