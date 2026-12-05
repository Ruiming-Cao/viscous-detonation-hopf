import Round2uBatch1056P0
import Round2uBatch1056P1
import Round2uBatch1056P2
import Round2uBatch1056P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1056S0N1536 : Budget r1056Packed 1056 r1056Den 0 1536 446 := @join r1056Packed 1056 r1056Den 0 768 768 48 398 r1056Part0 r1056Part1
private theorem r1056S1536N1172 : Budget r1056Packed 1056 r1056Den 1536 1172 628 := @join r1056Packed 1056 r1056Den 1536 768 404 603 25 r1056Part2 r1056Part3
private theorem r1056S0N2708 : Budget r1056Packed 1056 r1056Den 0 2708 1074 := @join r1056Packed 1056 r1056Den 0 1536 1172 446 628 r1056S0N1536 r1056S1536N1172
theorem r1056 : (∑ j : Row, |coeff 1056 j|) ≤ 8/10^11 :=
  close_row 1056 (p:=r1056Packed) (d:=r1056Den) (b:=1074) r1056Bits r1056Scale (by decide) r1056S0N2708
#print axioms r1056
end HopfSpec.MixedReport.FrozenRows.RowBatch
