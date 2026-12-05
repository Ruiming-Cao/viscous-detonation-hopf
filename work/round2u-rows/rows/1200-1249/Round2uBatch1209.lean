import Round2uBatch1209P0
import Round2uBatch1209P1
import Round2uBatch1209P2
import Round2uBatch1209P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1209S0N1536 : Budget r1209Packed 1209 r1209Den 0 1536 721 := @join r1209Packed 1209 r1209Den 0 768 768 48 673 r1209Part0 r1209Part1
private theorem r1209S1536N1172 : Budget r1209Packed 1209 r1209Den 1536 1172 1329 := @join r1209Packed 1209 r1209Den 1536 768 404 1304 25 r1209Part2 r1209Part3
private theorem r1209S0N2708 : Budget r1209Packed 1209 r1209Den 0 2708 2050 := @join r1209Packed 1209 r1209Den 0 1536 1172 721 1329 r1209S0N1536 r1209S1536N1172
theorem r1209 : (∑ j : Row, |coeff 1209 j|) ≤ 8/10^11 :=
  close_row 1209 (p:=r1209Packed) (d:=r1209Den) (b:=2050) r1209Bits r1209Scale (by decide) r1209S0N2708
#print axioms r1209
end HopfSpec.MixedReport.FrozenRows.RowBatch
