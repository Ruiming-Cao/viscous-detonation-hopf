import Round2uBatch1540P0
import Round2uBatch1540P1
import Round2uBatch1540P2
import Round2uBatch1540P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1540S0N1536 : Budget r1540Packed 1540 r1540Den 0 1536 98 := @join r1540Packed 1540 r1540Den 0 768 768 48 50 r1540Part0 r1540Part1
private theorem r1540S1536N1172 : Budget r1540Packed 1540 r1540Den 1536 1172 597 := @join r1540Packed 1540 r1540Den 1536 768 404 572 25 r1540Part2 r1540Part3
private theorem r1540S0N2708 : Budget r1540Packed 1540 r1540Den 0 2708 695 := @join r1540Packed 1540 r1540Den 0 1536 1172 98 597 r1540S0N1536 r1540S1536N1172
theorem r1540 : (∑ j : Row, |coeff 1540 j|) ≤ 8/10^11 :=
  close_row 1540 (p:=r1540Packed) (d:=r1540Den) (b:=695) r1540Bits r1540Scale (by decide) r1540S0N2708
#print axioms r1540
end HopfSpec.MixedReport.FrozenRows.RowBatch
