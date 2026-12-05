import Round2uBatch2407P0
import Round2uBatch2407P1
import Round2uBatch2407P2
import Round2uBatch2407P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2407S0N1536 : Budget r2407Packed 2407 r2407Den 0 1536 96 := @join r2407Packed 2407 r2407Den 0 768 768 48 48 r2407Part0 r2407Part1
private theorem r2407S1536N1172 : Budget r2407Packed 2407 r2407Den 1536 1172 788 := @join r2407Packed 2407 r2407Den 1536 768 404 48 740 r2407Part2 r2407Part3
private theorem r2407S0N2708 : Budget r2407Packed 2407 r2407Den 0 2708 884 := @join r2407Packed 2407 r2407Den 0 1536 1172 96 788 r2407S0N1536 r2407S1536N1172
theorem r2407 : (∑ j : Row, |coeff 2407 j|) ≤ 8/10^11 :=
  close_row 2407 (p:=r2407Packed) (d:=r2407Den) (b:=884) r2407Bits r2407Scale (by decide) r2407S0N2708
#print axioms r2407
end HopfSpec.MixedReport.FrozenRows.RowBatch
