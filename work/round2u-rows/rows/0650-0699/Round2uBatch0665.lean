import Round2uBatch0665P0
import Round2uBatch0665P1
import Round2uBatch0665P2
import Round2uBatch0665P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0665S0N1536 : Budget r0665Packed 665 r0665Den 0 1536 1619 := @join r0665Packed 665 r0665Den 0 768 768 231 1388 r0665Part0 r0665Part1
private theorem r0665S1536N1172 : Budget r0665Packed 665 r0665Den 1536 1172 1472 := @join r0665Packed 665 r0665Den 1536 768 404 1447 25 r0665Part2 r0665Part3
private theorem r0665S0N2708 : Budget r0665Packed 665 r0665Den 0 2708 3091 := @join r0665Packed 665 r0665Den 0 1536 1172 1619 1472 r0665S0N1536 r0665S1536N1172
theorem r0665 : (∑ j : Row, |coeff 665 j|) ≤ 8/10^11 :=
  close_row 665 (p:=r0665Packed) (d:=r0665Den) (b:=3091) r0665Bits r0665Scale (by decide) r0665S0N2708
#print axioms r0665
end HopfSpec.MixedReport.FrozenRows.RowBatch
