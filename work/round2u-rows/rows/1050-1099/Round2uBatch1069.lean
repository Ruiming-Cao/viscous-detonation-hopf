import Round2uBatch1069P0
import Round2uBatch1069P1
import Round2uBatch1069P2
import Round2uBatch1069P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1069S0N1536 : Budget r1069Packed 1069 r1069Den 0 1536 967 := @join r1069Packed 1069 r1069Den 0 768 768 48 919 r1069Part0 r1069Part1
private theorem r1069S1536N1172 : Budget r1069Packed 1069 r1069Den 1536 1172 1465 := @join r1069Packed 1069 r1069Den 1536 768 404 1440 25 r1069Part2 r1069Part3
private theorem r1069S0N2708 : Budget r1069Packed 1069 r1069Den 0 2708 2432 := @join r1069Packed 1069 r1069Den 0 1536 1172 967 1465 r1069S0N1536 r1069S1536N1172
theorem r1069 : (∑ j : Row, |coeff 1069 j|) ≤ 8/10^11 :=
  close_row 1069 (p:=r1069Packed) (d:=r1069Den) (b:=2432) r1069Bits r1069Scale (by decide) r1069S0N2708
#print axioms r1069
end HopfSpec.MixedReport.FrozenRows.RowBatch
