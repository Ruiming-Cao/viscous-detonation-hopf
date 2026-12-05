import Round2uBatch2015P0
import Round2uBatch2015P1
import Round2uBatch2015P2
import Round2uBatch2015P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2015S0N1536 : Budget r2015Packed 2015 r2015Den 0 1536 96 := @join r2015Packed 2015 r2015Den 0 768 768 48 48 r2015Part0 r2015Part1
private theorem r2015S1536N1172 : Budget r2015Packed 2015 r2015Den 1536 1172 298 := @join r2015Packed 2015 r2015Den 1536 768 404 273 25 r2015Part2 r2015Part3
private theorem r2015S0N2708 : Budget r2015Packed 2015 r2015Den 0 2708 394 := @join r2015Packed 2015 r2015Den 0 1536 1172 96 298 r2015S0N1536 r2015S1536N1172
theorem r2015 : (∑ j : Row, |coeff 2015 j|) ≤ 8/10^11 :=
  close_row 2015 (p:=r2015Packed) (d:=r2015Den) (b:=394) r2015Bits r2015Scale (by decide) r2015S0N2708
#print axioms r2015
end HopfSpec.MixedReport.FrozenRows.RowBatch
