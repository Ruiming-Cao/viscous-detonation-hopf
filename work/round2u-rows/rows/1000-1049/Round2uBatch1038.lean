import Round2uBatch1038P0
import Round2uBatch1038P1
import Round2uBatch1038P2
import Round2uBatch1038P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1038S0N1536 : Budget r1038Packed 1038 r1038Den 0 1536 1585 := @join r1038Packed 1038 r1038Den 0 768 768 48 1537 r1038Part0 r1038Part1
private theorem r1038S1536N1172 : Budget r1038Packed 1038 r1038Den 1536 1172 2510 := @join r1038Packed 1038 r1038Den 1536 768 404 2484 26 r1038Part2 r1038Part3
private theorem r1038S0N2708 : Budget r1038Packed 1038 r1038Den 0 2708 4095 := @join r1038Packed 1038 r1038Den 0 1536 1172 1585 2510 r1038S0N1536 r1038S1536N1172
theorem r1038 : (∑ j : Row, |coeff 1038 j|) ≤ 8/10^11 :=
  close_row 1038 (p:=r1038Packed) (d:=r1038Den) (b:=4095) r1038Bits r1038Scale (by decide) r1038S0N2708
#print axioms r1038
end HopfSpec.MixedReport.FrozenRows.RowBatch
