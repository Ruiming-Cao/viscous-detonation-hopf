import Round2uBatch1031P0
import Round2uBatch1031P1
import Round2uBatch1031P2
import Round2uBatch1031P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1031S0N1536 : Budget r1031Packed 1031 r1031Den 0 1536 619 := @join r1031Packed 1031 r1031Den 0 768 768 48 571 r1031Part0 r1031Part1
private theorem r1031S1536N1172 : Budget r1031Packed 1031 r1031Den 1536 1172 828 := @join r1031Packed 1031 r1031Den 1536 768 404 803 25 r1031Part2 r1031Part3
private theorem r1031S0N2708 : Budget r1031Packed 1031 r1031Den 0 2708 1447 := @join r1031Packed 1031 r1031Den 0 1536 1172 619 828 r1031S0N1536 r1031S1536N1172
theorem r1031 : (∑ j : Row, |coeff 1031 j|) ≤ 8/10^11 :=
  close_row 1031 (p:=r1031Packed) (d:=r1031Den) (b:=1447) r1031Bits r1031Scale (by decide) r1031S0N2708
#print axioms r1031
end HopfSpec.MixedReport.FrozenRows.RowBatch
