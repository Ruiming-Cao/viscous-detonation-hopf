import Round2uBatch2431P0
import Round2uBatch2431P1
import Round2uBatch2431P2
import Round2uBatch2431P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2431S0N1536 : Budget r2431Packed 2431 r2431Den 0 1536 96 := @join r2431Packed 2431 r2431Den 0 768 768 48 48 r2431Part0 r2431Part1
private theorem r2431S1536N1172 : Budget r2431Packed 2431 r2431Den 1536 1172 1238 := @join r2431Packed 2431 r2431Den 1536 768 404 48 1190 r2431Part2 r2431Part3
private theorem r2431S0N2708 : Budget r2431Packed 2431 r2431Den 0 2708 1334 := @join r2431Packed 2431 r2431Den 0 1536 1172 96 1238 r2431S0N1536 r2431S1536N1172
theorem r2431 : (∑ j : Row, |coeff 2431 j|) ≤ 8/10^11 :=
  close_row 2431 (p:=r2431Packed) (d:=r2431Den) (b:=1334) r2431Bits r2431Scale (by decide) r2431S0N2708
#print axioms r2431
end HopfSpec.MixedReport.FrozenRows.RowBatch
