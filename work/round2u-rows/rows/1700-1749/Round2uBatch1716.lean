import Round2uBatch1716P0
import Round2uBatch1716P1
import Round2uBatch1716P2
import Round2uBatch1716P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1716S0N1536 : Budget r1716Packed 1716 r1716Den 0 1536 96 := @join r1716Packed 1716 r1716Den 0 768 768 48 48 r1716Part0 r1716Part1
private theorem r1716S1536N1172 : Budget r1716Packed 1716 r1716Den 1536 1172 462 := @join r1716Packed 1716 r1716Den 1536 768 404 437 25 r1716Part2 r1716Part3
private theorem r1716S0N2708 : Budget r1716Packed 1716 r1716Den 0 2708 558 := @join r1716Packed 1716 r1716Den 0 1536 1172 96 462 r1716S0N1536 r1716S1536N1172
theorem r1716 : (∑ j : Row, |coeff 1716 j|) ≤ 8/10^11 :=
  close_row 1716 (p:=r1716Packed) (d:=r1716Den) (b:=558) r1716Bits r1716Scale (by decide) r1716S0N2708
#print axioms r1716
end HopfSpec.MixedReport.FrozenRows.RowBatch
