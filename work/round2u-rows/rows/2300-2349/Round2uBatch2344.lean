import Round2uBatch2344P0
import Round2uBatch2344P1
import Round2uBatch2344P2
import Round2uBatch2344P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2344S0N1536 : Budget r2344Packed 2344 r2344Den 0 1536 96 := @join r2344Packed 2344 r2344Den 0 768 768 48 48 r2344Part0 r2344Part1
private theorem r2344S1536N1172 : Budget r2344Packed 2344 r2344Den 1536 1172 202 := @join r2344Packed 2344 r2344Den 1536 768 404 48 154 r2344Part2 r2344Part3
private theorem r2344S0N2708 : Budget r2344Packed 2344 r2344Den 0 2708 298 := @join r2344Packed 2344 r2344Den 0 1536 1172 96 202 r2344S0N1536 r2344S1536N1172
theorem r2344 : (∑ j : Row, |coeff 2344 j|) ≤ 8/10^11 :=
  close_row 2344 (p:=r2344Packed) (d:=r2344Den) (b:=298) r2344Bits r2344Scale (by decide) r2344S0N2708
#print axioms r2344
end HopfSpec.MixedReport.FrozenRows.RowBatch
