import Round2uBatch2592P0
import Round2uBatch2592P1
import Round2uBatch2592P2
import Round2uBatch2592P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2592S0N1536 : Budget r2592Packed 2592 r2592Den 0 1536 96 := @join r2592Packed 2592 r2592Den 0 768 768 48 48 r2592Part0 r2592Part1
private theorem r2592S1536N1172 : Budget r2592Packed 2592 r2592Den 1536 1172 655 := @join r2592Packed 2592 r2592Den 1536 768 404 48 607 r2592Part2 r2592Part3
private theorem r2592S0N2708 : Budget r2592Packed 2592 r2592Den 0 2708 751 := @join r2592Packed 2592 r2592Den 0 1536 1172 96 655 r2592S0N1536 r2592S1536N1172
theorem r2592 : (∑ j : Row, |coeff 2592 j|) ≤ 8/10^11 :=
  close_row 2592 (p:=r2592Packed) (d:=r2592Den) (b:=751) r2592Bits r2592Scale (by decide) r2592S0N2708
#print axioms r2592
end HopfSpec.MixedReport.FrozenRows.RowBatch
