import Round2uBatch1903P0
import Round2uBatch1903P1
import Round2uBatch1903P2
import Round2uBatch1903P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1903S0N1536 : Budget r1903Packed 1903 r1903Den 0 1536 96 := @join r1903Packed 1903 r1903Den 0 768 768 48 48 r1903Part0 r1903Part1
private theorem r1903S1536N1172 : Budget r1903Packed 1903 r1903Den 1536 1172 428 := @join r1903Packed 1903 r1903Den 1536 768 404 403 25 r1903Part2 r1903Part3
private theorem r1903S0N2708 : Budget r1903Packed 1903 r1903Den 0 2708 524 := @join r1903Packed 1903 r1903Den 0 1536 1172 96 428 r1903S0N1536 r1903S1536N1172
theorem r1903 : (∑ j : Row, |coeff 1903 j|) ≤ 8/10^11 :=
  close_row 1903 (p:=r1903Packed) (d:=r1903Den) (b:=524) r1903Bits r1903Scale (by decide) r1903S0N2708
#print axioms r1903
end HopfSpec.MixedReport.FrozenRows.RowBatch
