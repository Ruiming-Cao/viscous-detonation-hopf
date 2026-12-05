import Round2uBatch2099P0
import Round2uBatch2099P1
import Round2uBatch2099P2
import Round2uBatch2099P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2099S0N1536 : Budget r2099Packed 2099 r2099Den 0 1536 96 := @join r2099Packed 2099 r2099Den 0 768 768 48 48 r2099Part0 r2099Part1
private theorem r2099S1536N1172 : Budget r2099Packed 2099 r2099Den 1536 1172 208 := @join r2099Packed 2099 r2099Den 1536 768 404 183 25 r2099Part2 r2099Part3
private theorem r2099S0N2708 : Budget r2099Packed 2099 r2099Den 0 2708 304 := @join r2099Packed 2099 r2099Den 0 1536 1172 96 208 r2099S0N1536 r2099S1536N1172
theorem r2099 : (∑ j : Row, |coeff 2099 j|) ≤ 8/10^11 :=
  close_row 2099 (p:=r2099Packed) (d:=r2099Den) (b:=304) r2099Bits r2099Scale (by decide) r2099S0N2708
#print axioms r2099
end HopfSpec.MixedReport.FrozenRows.RowBatch
