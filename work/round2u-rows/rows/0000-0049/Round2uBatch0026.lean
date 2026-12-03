import Round2uBatch0026P0
import Round2uBatch0026P1
import Round2uBatch0026P2
import Round2uBatch0026P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0026S0N1536 : Budget r0026Packed 26 r0026Den 0 1536 4470 := @join r0026Packed 26 r0026Den 0 768 768 2229 2241 r0026Part0 r0026Part1
private theorem r0026S1536N1172 : Budget r0026Packed 26 r0026Den 1536 1172 2363 := @join r0026Packed 26 r0026Den 1536 768 404 2338 25 r0026Part2 r0026Part3
private theorem r0026S0N2708 : Budget r0026Packed 26 r0026Den 0 2708 6833 := @join r0026Packed 26 r0026Den 0 1536 1172 4470 2363 r0026S0N1536 r0026S1536N1172
theorem r0026 : (∑ j : Row, |coeff 26 j|) ≤ 8/10^11 :=
  close_row 26 (p:=r0026Packed) (d:=r0026Den) (b:=6833) r0026Bits r0026Scale (by decide) r0026S0N2708
#print axioms r0026
end HopfSpec.MixedReport.FrozenRows.RowBatch
