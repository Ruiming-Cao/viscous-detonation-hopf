import Round2uBatch1952P0
import Round2uBatch1952P1
import Round2uBatch1952P2
import Round2uBatch1952P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1952S0N1536 : Budget r1952Packed 1952 r1952Den 0 1536 96 := @join r1952Packed 1952 r1952Den 0 768 768 48 48 r1952Part0 r1952Part1
private theorem r1952S1536N1172 : Budget r1952Packed 1952 r1952Den 1536 1172 299 := @join r1952Packed 1952 r1952Den 1536 768 404 274 25 r1952Part2 r1952Part3
private theorem r1952S0N2708 : Budget r1952Packed 1952 r1952Den 0 2708 395 := @join r1952Packed 1952 r1952Den 0 1536 1172 96 299 r1952S0N1536 r1952S1536N1172
theorem r1952 : (∑ j : Row, |coeff 1952 j|) ≤ 8/10^11 :=
  close_row 1952 (p:=r1952Packed) (d:=r1952Den) (b:=395) r1952Bits r1952Scale (by decide) r1952S0N2708
#print axioms r1952
end HopfSpec.MixedReport.FrozenRows.RowBatch
