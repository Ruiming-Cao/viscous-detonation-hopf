import Round2uBatch2586P0
import Round2uBatch2586P1
import Round2uBatch2586P2
import Round2uBatch2586P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2586S0N1536 : Budget r2586Packed 2586 r2586Den 0 1536 96 := @join r2586Packed 2586 r2586Den 0 768 768 48 48 r2586Part0 r2586Part1
private theorem r2586S1536N1172 : Budget r2586Packed 2586 r2586Den 1536 1172 4248 := @join r2586Packed 2586 r2586Den 1536 768 404 48 4200 r2586Part2 r2586Part3
private theorem r2586S0N2708 : Budget r2586Packed 2586 r2586Den 0 2708 4344 := @join r2586Packed 2586 r2586Den 0 1536 1172 96 4248 r2586S0N1536 r2586S1536N1172
theorem r2586 : (∑ j : Row, |coeff 2586 j|) ≤ 8/10^11 :=
  close_row 2586 (p:=r2586Packed) (d:=r2586Den) (b:=4344) r2586Bits r2586Scale (by decide) r2586S0N2708
#print axioms r2586
end HopfSpec.MixedReport.FrozenRows.RowBatch
