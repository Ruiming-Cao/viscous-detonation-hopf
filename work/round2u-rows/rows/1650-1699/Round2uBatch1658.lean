import Round2uBatch1658P0
import Round2uBatch1658P1
import Round2uBatch1658P2
import Round2uBatch1658P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1658S0N1536 : Budget r1658Packed 1658 r1658Den 0 1536 96 := @join r1658Packed 1658 r1658Den 0 768 768 48 48 r1658Part0 r1658Part1
private theorem r1658S1536N1172 : Budget r1658Packed 1658 r1658Den 1536 1172 1938 := @join r1658Packed 1658 r1658Den 1536 768 404 1913 25 r1658Part2 r1658Part3
private theorem r1658S0N2708 : Budget r1658Packed 1658 r1658Den 0 2708 2034 := @join r1658Packed 1658 r1658Den 0 1536 1172 96 1938 r1658S0N1536 r1658S1536N1172
theorem r1658 : (∑ j : Row, |coeff 1658 j|) ≤ 8/10^11 :=
  close_row 1658 (p:=r1658Packed) (d:=r1658Den) (b:=2034) r1658Bits r1658Scale (by decide) r1658S0N2708
#print axioms r1658
end HopfSpec.MixedReport.FrozenRows.RowBatch
