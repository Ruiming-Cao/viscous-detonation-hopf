import Round2uBatch2038P0
import Round2uBatch2038P1
import Round2uBatch2038P2
import Round2uBatch2038P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2038S0N1536 : Budget r2038Packed 2038 r2038Den 0 1536 96 := @join r2038Packed 2038 r2038Den 0 768 768 48 48 r2038Part0 r2038Part1
private theorem r2038S1536N1172 : Budget r2038Packed 2038 r2038Den 1536 1172 717 := @join r2038Packed 2038 r2038Den 1536 768 404 692 25 r2038Part2 r2038Part3
private theorem r2038S0N2708 : Budget r2038Packed 2038 r2038Den 0 2708 813 := @join r2038Packed 2038 r2038Den 0 1536 1172 96 717 r2038S0N1536 r2038S1536N1172
theorem r2038 : (∑ j : Row, |coeff 2038 j|) ≤ 8/10^11 :=
  close_row 2038 (p:=r2038Packed) (d:=r2038Den) (b:=813) r2038Bits r2038Scale (by decide) r2038S0N2708
#print axioms r2038
end HopfSpec.MixedReport.FrozenRows.RowBatch
