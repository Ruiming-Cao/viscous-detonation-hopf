import Round2uBatch1275P0
import Round2uBatch1275P1
import Round2uBatch1275P2
import Round2uBatch1275P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1275S0N1536 : Budget r1275Packed 1275 r1275Den 0 1536 385 := @join r1275Packed 1275 r1275Den 0 768 768 48 337 r1275Part0 r1275Part1
private theorem r1275S1536N1172 : Budget r1275Packed 1275 r1275Den 1536 1172 787 := @join r1275Packed 1275 r1275Den 1536 768 404 762 25 r1275Part2 r1275Part3
private theorem r1275S0N2708 : Budget r1275Packed 1275 r1275Den 0 2708 1172 := @join r1275Packed 1275 r1275Den 0 1536 1172 385 787 r1275S0N1536 r1275S1536N1172
theorem r1275 : (∑ j : Row, |coeff 1275 j|) ≤ 8/10^11 :=
  close_row 1275 (p:=r1275Packed) (d:=r1275Den) (b:=1172) r1275Bits r1275Scale (by decide) r1275S0N2708
#print axioms r1275
end HopfSpec.MixedReport.FrozenRows.RowBatch
