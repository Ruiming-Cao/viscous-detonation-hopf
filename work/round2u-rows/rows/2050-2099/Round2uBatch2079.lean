import Round2uBatch2079P0
import Round2uBatch2079P1
import Round2uBatch2079P2
import Round2uBatch2079P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2079S0N1536 : Budget r2079Packed 2079 r2079Den 0 1536 96 := @join r2079Packed 2079 r2079Den 0 768 768 48 48 r2079Part0 r2079Part1
private theorem r2079S1536N1172 : Budget r2079Packed 2079 r2079Den 1536 1172 269 := @join r2079Packed 2079 r2079Den 1536 768 404 244 25 r2079Part2 r2079Part3
private theorem r2079S0N2708 : Budget r2079Packed 2079 r2079Den 0 2708 365 := @join r2079Packed 2079 r2079Den 0 1536 1172 96 269 r2079S0N1536 r2079S1536N1172
theorem r2079 : (∑ j : Row, |coeff 2079 j|) ≤ 8/10^11 :=
  close_row 2079 (p:=r2079Packed) (d:=r2079Den) (b:=365) r2079Bits r2079Scale (by decide) r2079S0N2708
#print axioms r2079
end HopfSpec.MixedReport.FrozenRows.RowBatch
