import Round2uBatch1868P0
import Round2uBatch1868P1
import Round2uBatch1868P2
import Round2uBatch1868P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1868S0N1536 : Budget r1868Packed 1868 r1868Den 0 1536 96 := @join r1868Packed 1868 r1868Den 0 768 768 48 48 r1868Part0 r1868Part1
private theorem r1868S1536N1172 : Budget r1868Packed 1868 r1868Den 1536 1172 355 := @join r1868Packed 1868 r1868Den 1536 768 404 330 25 r1868Part2 r1868Part3
private theorem r1868S0N2708 : Budget r1868Packed 1868 r1868Den 0 2708 451 := @join r1868Packed 1868 r1868Den 0 1536 1172 96 355 r1868S0N1536 r1868S1536N1172
theorem r1868 : (∑ j : Row, |coeff 1868 j|) ≤ 8/10^11 :=
  close_row 1868 (p:=r1868Packed) (d:=r1868Den) (b:=451) r1868Bits r1868Scale (by decide) r1868S0N2708
#print axioms r1868
end HopfSpec.MixedReport.FrozenRows.RowBatch
