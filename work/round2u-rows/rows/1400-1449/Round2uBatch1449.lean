import Round2uBatch1449P0
import Round2uBatch1449P1
import Round2uBatch1449P2
import Round2uBatch1449P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1449S0N1536 : Budget r1449Packed 1449 r1449Den 0 1536 266 := @join r1449Packed 1449 r1449Den 0 768 768 48 218 r1449Part0 r1449Part1
private theorem r1449S1536N1172 : Budget r1449Packed 1449 r1449Den 1536 1172 1545 := @join r1449Packed 1449 r1449Den 1536 768 404 1520 25 r1449Part2 r1449Part3
private theorem r1449S0N2708 : Budget r1449Packed 1449 r1449Den 0 2708 1811 := @join r1449Packed 1449 r1449Den 0 1536 1172 266 1545 r1449S0N1536 r1449S1536N1172
theorem r1449 : (∑ j : Row, |coeff 1449 j|) ≤ 8/10^11 :=
  close_row 1449 (p:=r1449Packed) (d:=r1449Den) (b:=1811) r1449Bits r1449Scale (by decide) r1449S0N2708
#print axioms r1449
end HopfSpec.MixedReport.FrozenRows.RowBatch
