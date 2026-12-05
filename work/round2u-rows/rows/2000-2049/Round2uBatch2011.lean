import Round2uBatch2011P0
import Round2uBatch2011P1
import Round2uBatch2011P2
import Round2uBatch2011P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2011S0N1536 : Budget r2011Packed 2011 r2011Den 0 1536 96 := @join r2011Packed 2011 r2011Den 0 768 768 48 48 r2011Part0 r2011Part1
private theorem r2011S1536N1172 : Budget r2011Packed 2011 r2011Den 1536 1172 326 := @join r2011Packed 2011 r2011Den 1536 768 404 301 25 r2011Part2 r2011Part3
private theorem r2011S0N2708 : Budget r2011Packed 2011 r2011Den 0 2708 422 := @join r2011Packed 2011 r2011Den 0 1536 1172 96 326 r2011S0N1536 r2011S1536N1172
theorem r2011 : (∑ j : Row, |coeff 2011 j|) ≤ 8/10^11 :=
  close_row 2011 (p:=r2011Packed) (d:=r2011Den) (b:=422) r2011Bits r2011Scale (by decide) r2011S0N2708
#print axioms r2011
end HopfSpec.MixedReport.FrozenRows.RowBatch
