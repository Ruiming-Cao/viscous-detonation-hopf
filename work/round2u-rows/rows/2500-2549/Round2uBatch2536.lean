import Round2uBatch2536P0
import Round2uBatch2536P1
import Round2uBatch2536P2
import Round2uBatch2536P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2536S0N1536 : Budget r2536Packed 2536 r2536Den 0 1536 96 := @join r2536Packed 2536 r2536Den 0 768 768 48 48 r2536Part0 r2536Part1
private theorem r2536S1536N1172 : Budget r2536Packed 2536 r2536Den 1536 1172 879 := @join r2536Packed 2536 r2536Den 1536 768 404 48 831 r2536Part2 r2536Part3
private theorem r2536S0N2708 : Budget r2536Packed 2536 r2536Den 0 2708 975 := @join r2536Packed 2536 r2536Den 0 1536 1172 96 879 r2536S0N1536 r2536S1536N1172
theorem r2536 : (∑ j : Row, |coeff 2536 j|) ≤ 8/10^11 :=
  close_row 2536 (p:=r2536Packed) (d:=r2536Den) (b:=975) r2536Bits r2536Scale (by decide) r2536S0N2708
#print axioms r2536
end HopfSpec.MixedReport.FrozenRows.RowBatch
