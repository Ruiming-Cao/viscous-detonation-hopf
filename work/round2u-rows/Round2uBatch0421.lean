import Round2uBatch0421P0
import Round2uBatch0421P1
import Round2uBatch0421P2
import Round2uBatch0421P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0421S0N1536 : Budget r0421Packed 421 r0421Den 0 1536 2011 := @join r0421Packed 421 r0421Den 0 768 768 622 1389 r0421Part0 r0421Part1
private theorem r0421S1536N1172 : Budget r0421Packed 421 r0421Den 1536 1172 1412 := @join r0421Packed 421 r0421Den 1536 768 404 1387 25 r0421Part2 r0421Part3
private theorem r0421S0N2708 : Budget r0421Packed 421 r0421Den 0 2708 3423 := @join r0421Packed 421 r0421Den 0 1536 1172 2011 1412 r0421S0N1536 r0421S1536N1172
theorem r0421 : (∑ j : Row, |coeff 421 j|) ≤ 8/10^11 :=
  close_row 421 (p:=r0421Packed) (d:=r0421Den) (b:=3423) r0421Bits r0421Scale (by decide) r0421S0N2708
#print axioms r0421
end HopfSpec.MixedReport.FrozenRows.RowBatch
