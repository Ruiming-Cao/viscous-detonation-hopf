import Round2uBatch2237P0
import Round2uBatch2237P1
import Round2uBatch2237P2
import Round2uBatch2237P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2237S0N1536 : Budget r2237Packed 2237 r2237Den 0 1536 96 := @join r2237Packed 2237 r2237Den 0 768 768 48 48 r2237Part0 r2237Part1
private theorem r2237S1536N1172 : Budget r2237Packed 2237 r2237Den 1536 1172 178 := @join r2237Packed 2237 r2237Den 1536 768 404 136 42 r2237Part2 r2237Part3
private theorem r2237S0N2708 : Budget r2237Packed 2237 r2237Den 0 2708 274 := @join r2237Packed 2237 r2237Den 0 1536 1172 96 178 r2237S0N1536 r2237S1536N1172
theorem r2237 : (∑ j : Row, |coeff 2237 j|) ≤ 8/10^11 :=
  close_row 2237 (p:=r2237Packed) (d:=r2237Den) (b:=274) r2237Bits r2237Scale (by decide) r2237S0N2708
#print axioms r2237
end HopfSpec.MixedReport.FrozenRows.RowBatch
