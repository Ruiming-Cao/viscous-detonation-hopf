import Round2uBatch2144P0
import Round2uBatch2144P1
import Round2uBatch2144P2
import Round2uBatch2144P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2144S0N1536 : Budget r2144Packed 2144 r2144Den 0 1536 96 := @join r2144Packed 2144 r2144Den 0 768 768 48 48 r2144Part0 r2144Part1
private theorem r2144S1536N1172 : Budget r2144Packed 2144 r2144Den 1536 1172 117 := @join r2144Packed 2144 r2144Den 1536 768 404 92 25 r2144Part2 r2144Part3
private theorem r2144S0N2708 : Budget r2144Packed 2144 r2144Den 0 2708 213 := @join r2144Packed 2144 r2144Den 0 1536 1172 96 117 r2144S0N1536 r2144S1536N1172
theorem r2144 : (∑ j : Row, |coeff 2144 j|) ≤ 8/10^11 :=
  close_row 2144 (p:=r2144Packed) (d:=r2144Den) (b:=213) r2144Bits r2144Scale (by decide) r2144S0N2708
#print axioms r2144
end HopfSpec.MixedReport.FrozenRows.RowBatch
