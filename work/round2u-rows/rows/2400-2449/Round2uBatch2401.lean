import Round2uBatch2401P0
import Round2uBatch2401P1
import Round2uBatch2401P2
import Round2uBatch2401P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2401S0N1536 : Budget r2401Packed 2401 r2401Den 0 1536 96 := @join r2401Packed 2401 r2401Den 0 768 768 48 48 r2401Part0 r2401Part1
private theorem r2401S1536N1172 : Budget r2401Packed 2401 r2401Den 1536 1172 1190 := @join r2401Packed 2401 r2401Den 1536 768 404 48 1142 r2401Part2 r2401Part3
private theorem r2401S0N2708 : Budget r2401Packed 2401 r2401Den 0 2708 1286 := @join r2401Packed 2401 r2401Den 0 1536 1172 96 1190 r2401S0N1536 r2401S1536N1172
theorem r2401 : (∑ j : Row, |coeff 2401 j|) ≤ 8/10^11 :=
  close_row 2401 (p:=r2401Packed) (d:=r2401Den) (b:=1286) r2401Bits r2401Scale (by decide) r2401S0N2708
#print axioms r2401
end HopfSpec.MixedReport.FrozenRows.RowBatch
