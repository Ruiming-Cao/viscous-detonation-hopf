import Round2uBatch2437P0
import Round2uBatch2437P1
import Round2uBatch2437P2
import Round2uBatch2437P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2437S0N1536 : Budget r2437Packed 2437 r2437Den 0 1536 96 := @join r2437Packed 2437 r2437Den 0 768 768 48 48 r2437Part0 r2437Part1
private theorem r2437S1536N1172 : Budget r2437Packed 2437 r2437Den 1536 1172 2268 := @join r2437Packed 2437 r2437Den 1536 768 404 48 2220 r2437Part2 r2437Part3
private theorem r2437S0N2708 : Budget r2437Packed 2437 r2437Den 0 2708 2364 := @join r2437Packed 2437 r2437Den 0 1536 1172 96 2268 r2437S0N1536 r2437S1536N1172
theorem r2437 : (∑ j : Row, |coeff 2437 j|) ≤ 8/10^11 :=
  close_row 2437 (p:=r2437Packed) (d:=r2437Den) (b:=2364) r2437Bits r2437Scale (by decide) r2437S0N2708
#print axioms r2437
end HopfSpec.MixedReport.FrozenRows.RowBatch
