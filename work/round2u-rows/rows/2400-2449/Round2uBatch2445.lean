import Round2uBatch2445P0
import Round2uBatch2445P1
import Round2uBatch2445P2
import Round2uBatch2445P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2445S0N1536 : Budget r2445Packed 2445 r2445Den 0 1536 96 := @join r2445Packed 2445 r2445Den 0 768 768 48 48 r2445Part0 r2445Part1
private theorem r2445S1536N1172 : Budget r2445Packed 2445 r2445Den 1536 1172 2517 := @join r2445Packed 2445 r2445Den 1536 768 404 48 2469 r2445Part2 r2445Part3
private theorem r2445S0N2708 : Budget r2445Packed 2445 r2445Den 0 2708 2613 := @join r2445Packed 2445 r2445Den 0 1536 1172 96 2517 r2445S0N1536 r2445S1536N1172
theorem r2445 : (∑ j : Row, |coeff 2445 j|) ≤ 8/10^11 :=
  close_row 2445 (p:=r2445Packed) (d:=r2445Den) (b:=2613) r2445Bits r2445Scale (by decide) r2445S0N2708
#print axioms r2445
end HopfSpec.MixedReport.FrozenRows.RowBatch
