import Round2uBatch2212P0
import Round2uBatch2212P1
import Round2uBatch2212P2
import Round2uBatch2212P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2212S0N1536 : Budget r2212Packed 2212 r2212Den 0 1536 96 := @join r2212Packed 2212 r2212Den 0 768 768 48 48 r2212Part0 r2212Part1
private theorem r2212S1536N1172 : Budget r2212Packed 2212 r2212Den 1536 1172 105 := @join r2212Packed 2212 r2212Den 1536 768 404 79 26 r2212Part2 r2212Part3
private theorem r2212S0N2708 : Budget r2212Packed 2212 r2212Den 0 2708 201 := @join r2212Packed 2212 r2212Den 0 1536 1172 96 105 r2212S0N1536 r2212S1536N1172
theorem r2212 : (∑ j : Row, |coeff 2212 j|) ≤ 8/10^11 :=
  close_row 2212 (p:=r2212Packed) (d:=r2212Den) (b:=201) r2212Bits r2212Scale (by decide) r2212S0N2708
#print axioms r2212
end HopfSpec.MixedReport.FrozenRows.RowBatch
