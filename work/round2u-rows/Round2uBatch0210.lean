import Round2uBatch0210P0
import Round2uBatch0210P1
import Round2uBatch0210P2
import Round2uBatch0210P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0210S0N1536 : Budget r0210Packed 210 r0210Den 0 1536 4100 := @join r0210Packed 210 r0210Den 0 768 768 1730 2370 r0210Part0 r0210Part1
private theorem r0210S1536N1172 : Budget r0210Packed 210 r0210Den 1536 1172 2346 := @join r0210Packed 210 r0210Den 1536 768 404 2321 25 r0210Part2 r0210Part3
private theorem r0210S0N2708 : Budget r0210Packed 210 r0210Den 0 2708 6446 := @join r0210Packed 210 r0210Den 0 1536 1172 4100 2346 r0210S0N1536 r0210S1536N1172
theorem r0210 : (∑ j : Row, |coeff 210 j|) ≤ 8/10^11 :=
  close_row 210 (p:=r0210Packed) (d:=r0210Den) (b:=6446) r0210Bits r0210Scale (by decide) r0210S0N2708
#print axioms r0210
end HopfSpec.MixedReport.FrozenRows.RowBatch
