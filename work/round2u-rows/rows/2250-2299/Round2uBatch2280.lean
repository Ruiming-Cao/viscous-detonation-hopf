import Round2uBatch2280P0
import Round2uBatch2280P1
import Round2uBatch2280P2
import Round2uBatch2280P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2280S0N1536 : Budget r2280Packed 2280 r2280Den 0 1536 96 := @join r2280Packed 2280 r2280Den 0 768 768 48 48 r2280Part0 r2280Part1
private theorem r2280S1536N1172 : Budget r2280Packed 2280 r2280Den 1536 1172 117 := @join r2280Packed 2280 r2280Den 1536 768 404 69 48 r2280Part2 r2280Part3
private theorem r2280S0N2708 : Budget r2280Packed 2280 r2280Den 0 2708 213 := @join r2280Packed 2280 r2280Den 0 1536 1172 96 117 r2280S0N1536 r2280S1536N1172
theorem r2280 : (∑ j : Row, |coeff 2280 j|) ≤ 8/10^11 :=
  close_row 2280 (p:=r2280Packed) (d:=r2280Den) (b:=213) r2280Bits r2280Scale (by decide) r2280S0N2708
#print axioms r2280
end HopfSpec.MixedReport.FrozenRows.RowBatch
