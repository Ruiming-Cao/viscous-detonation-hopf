import Round2uBatch1815P0
import Round2uBatch1815P1
import Round2uBatch1815P2
import Round2uBatch1815P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1815S0N1536 : Budget r1815Packed 1815 r1815Den 0 1536 96 := @join r1815Packed 1815 r1815Den 0 768 768 48 48 r1815Part0 r1815Part1
private theorem r1815S1536N1172 : Budget r1815Packed 1815 r1815Den 1536 1172 509 := @join r1815Packed 1815 r1815Den 1536 768 404 484 25 r1815Part2 r1815Part3
private theorem r1815S0N2708 : Budget r1815Packed 1815 r1815Den 0 2708 605 := @join r1815Packed 1815 r1815Den 0 1536 1172 96 509 r1815S0N1536 r1815S1536N1172
theorem r1815 : (∑ j : Row, |coeff 1815 j|) ≤ 8/10^11 :=
  close_row 1815 (p:=r1815Packed) (d:=r1815Den) (b:=605) r1815Bits r1815Scale (by decide) r1815S0N2708
#print axioms r1815
end HopfSpec.MixedReport.FrozenRows.RowBatch
