import Round2uBatch2692P0
import Round2uBatch2692P1
import Round2uBatch2692P2
import Round2uBatch2692P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2692S0N1536 : Budget r2692Packed 2692 r2692Den 0 1536 96 := @join r2692Packed 2692 r2692Den 0 768 768 48 48 r2692Part0 r2692Part1
private theorem r2692S1536N1172 : Budget r2692Packed 2692 r2692Den 1536 1172 304 := @join r2692Packed 2692 r2692Den 1536 768 404 48 256 r2692Part2 r2692Part3
private theorem r2692S0N2708 : Budget r2692Packed 2692 r2692Den 0 2708 400 := @join r2692Packed 2692 r2692Den 0 1536 1172 96 304 r2692S0N1536 r2692S1536N1172
theorem r2692 : (∑ j : Row, |coeff 2692 j|) ≤ 8/10^11 :=
  close_row 2692 (p:=r2692Packed) (d:=r2692Den) (b:=400) r2692Bits r2692Scale (by decide) r2692S0N2708
#print axioms r2692
end HopfSpec.MixedReport.FrozenRows.RowBatch
