import Round2uBatch2421P0
import Round2uBatch2421P1
import Round2uBatch2421P2
import Round2uBatch2421P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2421S0N1536 : Budget r2421Packed 2421 r2421Den 0 1536 96 := @join r2421Packed 2421 r2421Den 0 768 768 48 48 r2421Part0 r2421Part1
private theorem r2421S1536N1172 : Budget r2421Packed 2421 r2421Den 1536 1172 1719 := @join r2421Packed 2421 r2421Den 1536 768 404 48 1671 r2421Part2 r2421Part3
private theorem r2421S0N2708 : Budget r2421Packed 2421 r2421Den 0 2708 1815 := @join r2421Packed 2421 r2421Den 0 1536 1172 96 1719 r2421S0N1536 r2421S1536N1172
theorem r2421 : (∑ j : Row, |coeff 2421 j|) ≤ 8/10^11 :=
  close_row 2421 (p:=r2421Packed) (d:=r2421Den) (b:=1815) r2421Bits r2421Scale (by decide) r2421S0N2708
#print axioms r2421
end HopfSpec.MixedReport.FrozenRows.RowBatch
