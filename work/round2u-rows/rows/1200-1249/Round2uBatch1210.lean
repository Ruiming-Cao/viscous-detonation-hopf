import Round2uBatch1210P0
import Round2uBatch1210P1
import Round2uBatch1210P2
import Round2uBatch1210P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1210S0N1536 : Budget r1210Packed 1210 r1210Den 0 1536 1206 := @join r1210Packed 1210 r1210Den 0 768 768 48 1158 r1210Part0 r1210Part1
private theorem r1210S1536N1172 : Budget r1210Packed 1210 r1210Den 1536 1172 2444 := @join r1210Packed 1210 r1210Den 1536 768 404 2419 25 r1210Part2 r1210Part3
private theorem r1210S0N2708 : Budget r1210Packed 1210 r1210Den 0 2708 3650 := @join r1210Packed 1210 r1210Den 0 1536 1172 1206 2444 r1210S0N1536 r1210S1536N1172
theorem r1210 : (∑ j : Row, |coeff 1210 j|) ≤ 8/10^11 :=
  close_row 1210 (p:=r1210Packed) (d:=r1210Den) (b:=3650) r1210Bits r1210Scale (by decide) r1210S0N2708
#print axioms r1210
end HopfSpec.MixedReport.FrozenRows.RowBatch
