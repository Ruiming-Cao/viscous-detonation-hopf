import Round2uBatch1814P0
import Round2uBatch1814P1
import Round2uBatch1814P2
import Round2uBatch1814P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1814S0N1536 : Budget r1814Packed 1814 r1814Den 0 1536 96 := @join r1814Packed 1814 r1814Den 0 768 768 48 48 r1814Part0 r1814Part1
private theorem r1814S1536N1172 : Budget r1814Packed 1814 r1814Den 1536 1172 1413 := @join r1814Packed 1814 r1814Den 1536 768 404 1388 25 r1814Part2 r1814Part3
private theorem r1814S0N2708 : Budget r1814Packed 1814 r1814Den 0 2708 1509 := @join r1814Packed 1814 r1814Den 0 1536 1172 96 1413 r1814S0N1536 r1814S1536N1172
theorem r1814 : (∑ j : Row, |coeff 1814 j|) ≤ 8/10^11 :=
  close_row 1814 (p:=r1814Packed) (d:=r1814Den) (b:=1509) r1814Bits r1814Scale (by decide) r1814S0N2708
#print axioms r1814
end HopfSpec.MixedReport.FrozenRows.RowBatch
