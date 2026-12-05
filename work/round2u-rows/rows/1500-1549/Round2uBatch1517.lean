import Round2uBatch1517P0
import Round2uBatch1517P1
import Round2uBatch1517P2
import Round2uBatch1517P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1517S0N1536 : Budget r1517Packed 1517 r1517Den 0 1536 139 := @join r1517Packed 1517 r1517Den 0 768 768 48 91 r1517Part0 r1517Part1
private theorem r1517S1536N1172 : Budget r1517Packed 1517 r1517Den 1536 1172 1364 := @join r1517Packed 1517 r1517Den 1536 768 404 1339 25 r1517Part2 r1517Part3
private theorem r1517S0N2708 : Budget r1517Packed 1517 r1517Den 0 2708 1503 := @join r1517Packed 1517 r1517Den 0 1536 1172 139 1364 r1517S0N1536 r1517S1536N1172
theorem r1517 : (∑ j : Row, |coeff 1517 j|) ≤ 8/10^11 :=
  close_row 1517 (p:=r1517Packed) (d:=r1517Den) (b:=1503) r1517Bits r1517Scale (by decide) r1517S0N2708
#print axioms r1517
end HopfSpec.MixedReport.FrozenRows.RowBatch
