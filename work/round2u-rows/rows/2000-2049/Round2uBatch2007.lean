import Round2uBatch2007P0
import Round2uBatch2007P1
import Round2uBatch2007P2
import Round2uBatch2007P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2007S0N1536 : Budget r2007Packed 2007 r2007Den 0 1536 96 := @join r2007Packed 2007 r2007Den 0 768 768 48 48 r2007Part0 r2007Part1
private theorem r2007S1536N1172 : Budget r2007Packed 2007 r2007Den 1536 1172 306 := @join r2007Packed 2007 r2007Den 1536 768 404 281 25 r2007Part2 r2007Part3
private theorem r2007S0N2708 : Budget r2007Packed 2007 r2007Den 0 2708 402 := @join r2007Packed 2007 r2007Den 0 1536 1172 96 306 r2007S0N1536 r2007S1536N1172
theorem r2007 : (∑ j : Row, |coeff 2007 j|) ≤ 8/10^11 :=
  close_row 2007 (p:=r2007Packed) (d:=r2007Den) (b:=402) r2007Bits r2007Scale (by decide) r2007S0N2708
#print axioms r2007
end HopfSpec.MixedReport.FrozenRows.RowBatch
