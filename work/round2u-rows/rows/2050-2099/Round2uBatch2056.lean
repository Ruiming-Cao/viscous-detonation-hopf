import Round2uBatch2056P0
import Round2uBatch2056P1
import Round2uBatch2056P2
import Round2uBatch2056P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2056S0N1536 : Budget r2056Packed 2056 r2056Den 0 1536 96 := @join r2056Packed 2056 r2056Den 0 768 768 48 48 r2056Part0 r2056Part1
private theorem r2056S1536N1172 : Budget r2056Packed 2056 r2056Den 1536 1172 193 := @join r2056Packed 2056 r2056Den 1536 768 404 168 25 r2056Part2 r2056Part3
private theorem r2056S0N2708 : Budget r2056Packed 2056 r2056Den 0 2708 289 := @join r2056Packed 2056 r2056Den 0 1536 1172 96 193 r2056S0N1536 r2056S1536N1172
theorem r2056 : (∑ j : Row, |coeff 2056 j|) ≤ 8/10^11 :=
  close_row 2056 (p:=r2056Packed) (d:=r2056Den) (b:=289) r2056Bits r2056Scale (by decide) r2056S0N2708
#print axioms r2056
end HopfSpec.MixedReport.FrozenRows.RowBatch
