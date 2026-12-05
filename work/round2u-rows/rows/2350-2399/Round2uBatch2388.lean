import Round2uBatch2388P0
import Round2uBatch2388P1
import Round2uBatch2388P2
import Round2uBatch2388P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2388S0N1536 : Budget r2388Packed 2388 r2388Den 0 1536 96 := @join r2388Packed 2388 r2388Den 0 768 768 48 48 r2388Part0 r2388Part1
private theorem r2388S1536N1172 : Budget r2388Packed 2388 r2388Den 1536 1172 365 := @join r2388Packed 2388 r2388Den 1536 768 404 48 317 r2388Part2 r2388Part3
private theorem r2388S0N2708 : Budget r2388Packed 2388 r2388Den 0 2708 461 := @join r2388Packed 2388 r2388Den 0 1536 1172 96 365 r2388S0N1536 r2388S1536N1172
theorem r2388 : (∑ j : Row, |coeff 2388 j|) ≤ 8/10^11 :=
  close_row 2388 (p:=r2388Packed) (d:=r2388Den) (b:=461) r2388Bits r2388Scale (by decide) r2388S0N2708
#print axioms r2388
end HopfSpec.MixedReport.FrozenRows.RowBatch
