import Round2uBatch0437P0
import Round2uBatch0437P1
import Round2uBatch0437P2
import Round2uBatch0437P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0437S0N1536 : Budget r0437Packed 437 r0437Den 0 1536 1967 := @join r0437Packed 437 r0437Den 0 768 768 597 1370 r0437Part0 r0437Part1
private theorem r0437S1536N1172 : Budget r0437Packed 437 r0437Den 1536 1172 1349 := @join r0437Packed 437 r0437Den 1536 768 404 1324 25 r0437Part2 r0437Part3
private theorem r0437S0N2708 : Budget r0437Packed 437 r0437Den 0 2708 3316 := @join r0437Packed 437 r0437Den 0 1536 1172 1967 1349 r0437S0N1536 r0437S1536N1172
theorem r0437 : (∑ j : Row, |coeff 437 j|) ≤ 8/10^11 :=
  close_row 437 (p:=r0437Packed) (d:=r0437Den) (b:=3316) r0437Bits r0437Scale (by decide) r0437S0N2708
#print axioms r0437
end HopfSpec.MixedReport.FrozenRows.RowBatch
